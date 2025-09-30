From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] cygwin: add hook to create executable links without .exe extension
Date: Tue, 30 Sep 2025 16:23:54 +0000
Message-ID: <447520.patch.30bb461dd775@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/30bb461dd7750703c1c1336820fbb33eb3df257c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/create-exe-links.sh | 21 +++++++++++++++++++++
 pkgs/stdenv/generic/make-derivation.nix     |  5 ++++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/cygwin/create-exe-links.sh

diff --git a/pkgs/os-specific/cygwin/create-exe-links.sh b/pkgs/os-specific/cygwin/create-exe-links.sh
new file mode 100644
index 000000000000..22858d6000bc
--- /dev/null
+++ b/pkgs/os-specific/cygwin/create-exe-links.sh
@@ -0,0 +1,21 @@
+linkEXEs() {
+  if [ ! -d "$prefix" ]; then return; fi
+  (
+    set -e
+    shopt -s globstar nullglob
+
+    cd "$prefix"
+
+    local target
+    for target in {bin,libexec}/**/*.exe; do
+      if [[ -f "$target" && ! -e "${target%.exe}" ]]; then
+         local link
+         link=$(basename "$target")
+         echo "linkEXEs: creating link for $target" >&2
+         ln -s "$link" "${target%.exe}"
+      fi
+    done
+  )
+}
+
+fixupOutputHooks+=(linkEXEs)
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index cdfeb34a2411..b1b520c73121 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -475,7 +475,10 @@ let
           nativeBuildInputs
           ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
           ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
-          ++ optional isCygwin ../../build-support/setup-hooks/cygwin-dll-link.sh
+          ++ optionals isCygwin [
+            ../../build-support/setup-hooks/cygwin-dll-link.sh
+            ../../os-specific/cygwin/create-exe-links.sh
+          ]
           ++ optionals doCheck nativeCheckInputs
           ++ optionals doInstallCheck nativeInstallCheckInputs;
 
