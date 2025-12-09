From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glycin: make /usr optional
Date: Tue, 09 Dec 2025 21:15:55 +0000
Message-ID: <469403.patch.3a15ff2bdd75@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403/commits/3a15ff2bdd751b0e330ae8c18b6709ca5bf57faa
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libglycin/glycin-3-optional-usr.patch        | 13 +++++++++++++
 pkgs/by-name/li/libglycin/package.nix               |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/li/libglycin/glycin-3-optional-usr.patch

diff --git a/pkgs/by-name/li/libglycin/glycin-3-optional-usr.patch b/pkgs/by-name/li/libglycin/glycin-3-optional-usr.patch
new file mode 100644
index 000000000000..96a07d162721
--- /dev/null
+++ b/pkgs/by-name/li/libglycin/glycin-3-optional-usr.patch
@@ -0,0 +1,13 @@
+diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
+index d840674..475d4be 100644
+--- a/vendor/glycin/src/sandbox.rs
++++ b/vendor/glycin/src/sandbox.rs
+@@ -292,7 +292,7 @@ impl Sandbox {
+             "--chdir",
+             "/",
+             // Make /usr available as read only
+-            "--ro-bind",
++            "--ro-bind-try",
+             "/usr",
+             "/usr",
+             // Make tmpfs dev available
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 324c6ff988d2..cc2db7bddc8b 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patch -p2 < ${finalAttrs.passthru.glycin3PathsPatch}
+    patch -p2 < ${finalAttrs.passthru.glycin3OptionalUsrPatch}
 
     patchShebangs \
       build-aux/crates-version.py
@@ -120,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     glycin3PathsPatch = replaceVars ./fix-glycin-3-paths.patch {
       bwrap = "${bubblewrap}/bin/bwrap";
     };
+
+    glycin3OptionalUsrPatch = ./glycin-3-optional-usr.patch;
   };
 
   meta = {
