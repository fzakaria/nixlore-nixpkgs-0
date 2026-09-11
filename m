From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Fri, 11 Sep 2026 08:22:34 +0000
Message-ID: <554081.r5176446780@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#pullrequestreview-5176446780
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add aarch64-linux:
```patch
--- /home/tlv/downloads/package.nix	2026-09-11 09:20:03.152267664 +0100
+++ /home/tlv/downloads/package(1).nix	2026-09-11 09:20:14.251350483 +0100
@@ -37,11 +37,18 @@
     '';
   };
 
+  # pnpm resolves platform-conditioned optional dependencies per host
+  # platform, so the store contents differ between x86_64-linux and
+  # aarch64-linux (the optional native deps) and so does the hash.
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-9/sSWKnsgS9Owl+TDTqzz+VjFlYo3hOWhaDJ4ReYUMA=";
+    hash =
+      if stdenv.hostPlatform.isAarch64 then
+        "sha256-/VnxXqJ3MUXIPB4rXOKu5FtArYVjyEry4ptRNHxYnrc="
+      else
+        "sha256-9/sSWKnsgS9Owl+TDTqzz+VjFlYo3hOWhaDJ4ReYUMA=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +61,8 @@
 
   preBuild = ''
     export DSH_CLIENT_COMMIT_HASH=$(cat $src/.git-commit)
-    export DSH_CLIENT_BUILD_PROFILE="official";
+    # Avoid client window title defaulting to "DSH Local Build";
+    export DSH_CLIENT_TITLE="DeepSeek Harness"
   '';
 
   # The root 'build' script runs both 'build:lib' and 'build:web'
@@ -123,24 +131,36 @@
 
       # Boots the web profile and verifies the server actually serves. Guards the
       # fragile parts: the loader's bare import() of workspace specifiers and the
-      # --expose-internals requirement.
+      # --expose-internals requirement. Since 0.1.2, the index requires a
+      # one-time launch token: the boot log prints the authenticated URL whose
+      # token mints a session cookie; exchange it and load the index with that
+      # cookie.
       web-boot = runCommand "deepseek-harness-web-boot" { nativeBuildInputs = [ curl ]; } ''
         export HOME=$TMPDIR
-        ${finalAttrs.finalPackage}/bin/dsh --profile web >server.log 2>&1 &
+        ${finalAttrs.finalPackage}/bin/dsh --profile web --no-open >server.log 2>&1 &
         pid=$!
         trap 'kill $pid 2>/dev/null || true' EXIT
 
         for i in $(seq 1 60); do
-          if curl -fsS http://127.0.0.1:3080/ >page.html 2>/dev/null \
-            && grep -q '<!doctype html>' page.html; then
-            touch $out
-            exit 0
+          if launch_url=$(grep -o 'http://127.0.0.1:3080/?token=[^[:space:]]*' server.log); then
+            break
           fi
           sleep 1
         done
-        echo "dsh web profile failed to serve http://127.0.0.1:3080/" >&2
-        cat server.log >&2
-        exit 1
+        if [ -z "''${launch_url:-}" ]; then
+          echo "dsh web profile failed to print the authenticated launch URL" >&2
+          cat server.log >&2
+          exit 1
+        fi
+
+        # Mint the session cookie, then load the index through the redirect.
+        if ! curl -fsSL -c cookies.txt "$launch_url" >page.html 2>curl.log \
+          || ! grep -q '<!doctype html>' page.html; then
+          echo "dsh web profile failed to serve the index via the launch token" >&2
+          cat curl.log server.log >&2
+          exit 1
+        fi
+        touch $out
       '';
     };
   };
@@ -157,7 +177,10 @@
 
     mainProgram = "dsh";
 
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     maintainers = with lib.maintainers; [ Dietr1ch ];
   };
 })
```
