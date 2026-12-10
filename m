From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: add passthru.updateScript
Date: Thu, 10 Dec 2026 14:41:25 +0000
Message-ID: <600363.patch.4f115c3919fa@nixpkgs.nixlore.dev>
In-Reply-To: <600363@nixpkgs.nixlore.dev>
References: <600363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600363/commits/4f115c3919fa984c65d36caea8b90898488d476e
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires to determine the latest release and store in `GIT_VERSION`
variable as well as the time of the release to set `GIT_DATE`

So in the future, it is possible to update with:

```
nix-shell maintainers/scripts/update.nix --argstr package verible
```

Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/ve/verible/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index fc85c9c6d1c8..75036b0e991e 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -9,6 +9,11 @@
   flex,
   python3,
   cctools,
+  writeShellApplication,
+  curl,
+  gnused,
+  jq,
+  nix-update,
 }:
 
 let
@@ -102,12 +107,55 @@ buildBazelPackage {
     '';
   };
 
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-verible";
+    runtimeInputs = [
+      curl
+      gnused
+      jq
+      nix-update
+    ];
+    text = ''
+      # Updating requires
+      #  * setting GIT_VERSION of latest release
+      #  * setting the date of that release and set GIT_DATE
+      pkg_file="pkgs/by-name/ve/verible/package.nix"
+
+      curl_args=(--fail --silent --show-error --location)
+      if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+        curl_args+=(--header "Authorization: Bearer $GITHUB_TOKEN")
+      fi
+
+      release=$(curl "''${curl_args[@]}" "https://api.github.com/repos/chipsalliance/verible/releases/latest")
+      latest_version=$(jq -er '.tag_name' <<< "$release")
+      latest_date=$(jq -er '.created_at | .[0:10] | select(test("^[0-9]{4}-[0-9]{2}-[0-9]{2}$"))' <<< "$release")
+
+      current_version=$(sed -nE 's/^[[:space:]]*GIT_VERSION = "([^"]+)";/\1/p' "$pkg_file")
+      if [[ -z "$current_version" ]]; then
+        echo "Failed to read current GIT_VERSION from $pkg_file" >&2
+        exit 1
+      fi
+      if [[ "$current_version" == "$latest_version" ]]; then
+        echo "verible is already up-to-date ($current_version)"
+        exit 0
+      fi
+
+      sed -i -E \
+        -e "s|^([[:space:]]*GIT_DATE = \")[^\"]+(\";)|\1$latest_date\2|" \
+        -e "s|^([[:space:]]*GIT_VERSION = \")[^\"]+(\";)|\1$latest_version\2|" \
+        "$pkg_file"
+
+      nix-update --version=skip --custom-dep deps "''${UPDATE_NIX_ATTR_PATH:-verible}"
+    '';
+  });
+
   meta = {
     description = "Suite of SystemVerilog developer tools. Including a style-linter, indexer, formatter, and language server";
     homepage = "https://github.com/chipsalliance/verible";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       hzeller
+      lromor
       newam
     ];
   };
