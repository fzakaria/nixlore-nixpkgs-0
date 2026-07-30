From: "xaltsc" <hey+dev@xaltsc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Thu, 30 Jul 2026 01:22:24 +0000
Message-ID: <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <547270@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270/commits/964489f4bdb7e9d1b1e6bf0e1e31b228eaf24362
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 47 ++++++++++++++++++++++++--
 pkgs/by-name/go/gomuks-web/update.sh   |  2 +-
 2 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 0ee8671cb9a6..d66fb6968e0a 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -7,6 +7,12 @@
   npmHooks,
   pkg-config,
   libheif,
+
+  writeShellApplication,
+  _experimental-update-script-combinators,
+  nix-update-script,
+  nix,
+  jq,
 }:
 
 buildGoModule (finalAttrs: {
@@ -76,14 +82,51 @@ buildGoModule (finalAttrs: {
     mv $out/bin/gomuks $out/bin/gomuks-web
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    ./update.sh
+
+    # Update gomuks-desktop
+    (lib.getExe (writeShellApplication {
+      name = "gomuks-desktop-electron-updater";
+      runtimeInputs = [
+        nix
+        jq
+      ];
+      runtimeEnv = {
+        PNAME = finalAttrs.pname; # we actually don't care as `-desktop` inherits the source
+        PKG_DIR = toString ./.; # nixpkgs-vet complains if we refer to a file outside this dir
+      };
+      text = ''
+        set -euo pipefail
+
+        new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)/desktop"
+        new_electron_major="$(jq -r '.devDependencies.electron' "$new_src/package.json" | cut -d. -f1)"
+
+        sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_DIR/../gomuks-desktop/package.nix"
+      '';
+    }))
+    (nix-update-script {
+      # Updates npmDepsHash
+      attrPath = "gomuks-desktop";
+      extraArgs = [
+        "--no-src"
+        "--version=skip"
+      ];
+    })
+  ];
 
   meta = {
     mainProgram = "gomuks-web";
     description = "Matrix client written in Go";
     homepage = "https://github.com/tulir/gomuks";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.zaphyra ];
+    maintainers = with lib.maintainers; [
+      zaphyra
+
+      # For the gomuks-desktop update script
+      logn
+      xaltsc
+    ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/go/gomuks-web/update.sh b/pkgs/by-name/go/gomuks-web/update.sh
index 20495a10f2fe..628c5c5e0835 100755
--- a/pkgs/by-name/go/gomuks-web/update.sh
+++ b/pkgs/by-name/go/gomuks-web/update.sh
@@ -17,4 +17,4 @@ VERSION="${RELEASE#v}"
 # Debug
 echo "Release ${RELEASE} -> Version ${VERSION}"
 
-nix-update --build --commit --version "${VERSION}" gomuks-web
+nix-update --build --version "${VERSION}" gomuks-web
