From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchurl: Use url list if flat hash does not match
Date: Thu, 05 Nov 2026 23:09:30 +0000
Message-ID: <583813.patch.d3758dbea44c@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813/commits/d3758dbea44cf1fba72f34c8adc920b3e7290651
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh | 90 +++++++++++++++++++++++++-
 pkgs/build-support/fetchurl/tests.nix  | 29 +++++++++
 2 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 9a5a8e2f7987..590932db3648 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -72,6 +72,40 @@ tryDownload() {
     done
 }
 
+getHash() {
+  local target="$1"
+  local hash_type hasher hash
+
+  if [[ "$outputHashMode" != "flat" || -n "$postFetch" || -n "${outputHashAlgo:-}" ]]; then
+    # postFetch can screw with it so we cannot check,
+    # and we are not recreating a nar file within here for recursive hash.
+    # we will only support retries with an sri hash
+    echo ""
+    return 0
+  fi
+
+  # Get the sri hash type
+  hash_type="${outputHash%%-*}"
+
+  case "$hash_type" in
+    sha256)
+      hasher=sha256sum
+      ;;
+    sha512)
+      hasher=sha512sum
+      ;;
+    *)
+      echo ""
+      return 0
+      ;;
+  esac
+
+  # We'll just only support sri hashes rather than
+  # make it more complicated
+  hash="$("$hasher" < "$target" | cut -d' ' -f1 | basenc --base16 -d | basenc --base64 -w0 || true)"
+
+  echo "$hash_type-$hash"
+}
 
 finish() {
     local skipPostFetch="$1"
@@ -195,8 +229,10 @@ fi
 # URL list may contain ?. No glob expansion for that, please
 set -o noglob
 
-success=
+last_success="$(mktemp -u)"
 for url in "${resolvedUrls[@]}"; do
+    success=
+
     if [ -z "$postFetch" ]; then
        case "$url" in
            https://github.com/*/archive/*)
@@ -210,9 +246,59 @@ for url in "${resolvedUrls[@]}"; do
        esac
     fi
     tryDownload "$url" "$downloadedFile"
-    if test -n "$success"; then finish; fi
+
+    if [[ -n "$success" ]]; then
+      # If `hash` is an empty string, it means
+      # we cannot calculate the hash ourselves.
+      hash="$(getHash "$downloadedFile" || true)"
+    else
+      # If curl fails, we should always go to the next url
+      # (or finish). This is required for mirror:// urls.
+      #
+      # We need to delete or else curl gets confused by trying
+      # to resume the download. This will always lead to a hash
+      # mismatch if it tries to resume on the next download.
+      rm -f -- "$downloadedFile"
+      continue
+    fi
+
+    if [[ -z "$hash" || "$hash" == "$outputHash" ]]; then
+      # Either:
+      # - Unsupported hash, recusive or unsupported SRI, and we cannot do anything further
+      # - The hashes match
+      #
+      # So we should break to the end as there is nothing left to do.
+      break
+    else
+      # This occurs when all are true:
+      # 1. Curl reported a successful download (guarded after tryDownload)
+      # 2. Flat hashing (guarded with `-z $hash`)
+      # 3. The hash does not match (guarded with check in above case)
+      #
+      # Thus we should cache the download, and continue to the next attempt. The cache
+      # is for when `hash = ""` and `hash = lib.fakeHash`, so we must provide the successfully downloaded
+      # data for the trust-on-first-use case.
+      #
+      # We cannot leave the download location with what curl put in it, as the contents get
+      # messed up by curl attempting to resume the download.
+      mv -fT -- "$downloadedFile" "$last_success" || true
+      continue
+    fi
 done
 
+if [[ ! -f "$downloadedFile" && -f "$last_success" ]]; then
+  # This occurs when:
+  # 1. Flat hashing (last_success will not exist if not)
+  # 2. There has been at least one successful download (last_success will not exist without a success)
+  # 3. None of the hashes have matched (if one matches downloadedFile will exist as we do not move it on success)
+  # 4. The final download succeeded (? test)
+  # So pull the cached download out and put it in place for TOFU.
+  mv -fT -- "$last_success" "$downloadedFile"
+  success=1
+fi
+
+if test -n "$success"; then finish; fi
+
 # Restore globbing settings
 set +o noglob
 
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index 91b5638f5f05..2ca3d07ddf9e 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -271,4 +271,33 @@ in
     '';
   });
 
+  retry = testers.invalidateFetcherByDrvHash fetchurl {
+    name = "retry-test";
+    # Other things to test that cannot be added since they result in hash invalidations:
+    # 1. Set the hash to lib.fakeHash and run it. Make sure it returns the correct hash
+    # 2. Set the final URL to an invalid URL that doesn't go anywhere + fakeHash. Make sure it returns the right hash.
+    # 3. fakeHash + final url that disconnects. Make sure it returns the correct hash.
+    urls = [
+      "google.com"
+      "https://github.com/BurntSushi/ripgrep/archive/refs/tags/15.2.0.tar.gz"
+    ];
+    hash = "sha256-dgUknT6w1fFw40FEmOM0Tiax56FHrsUYtXCQuAA2pWI=";
+  };
+
+  retry-512 = testers.invalidateFetcherByDrvHash fetchurl {
+    name = "retry-512";
+    urls = [
+      "google.com"
+      "https://github.com/BurntSushi/ripgrep/archive/refs/tags/15.2.0.tar.gz"
+    ];
+    hash = "sha512-/n48NsjM/cKS19Gsjalcq0Jktj/IkgnnoZVX7ynRxhiZK8XCQb5TQXqnhdyDSiOfEO7GxY2l+UOPD0qGDBhX1A==";
+  };
+
+  recursive-hash = testers.invalidateFetcherByDrvHash fetchurl {
+    # This hashes the NAR of the file rather than the file itself.
+    name = "recursive-test";
+    recursiveHash = true;
+    url = "https://github.com/BurntSushi/ripgrep/archive/refs/tags/15.2.0.tar.gz";
+    hash = "sha256-GA2Covm/Vlb3yyWS5Eh3jKWU/yDqlk+S83qcxp+hsik=";
+  };
 }
