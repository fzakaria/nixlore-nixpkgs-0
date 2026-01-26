From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lact: 0.8.3 -> 0.8.4
Date: Mon, 26 Jan 2026 06:14:52 +0000
Message-ID: <483886.patch.d60a0840d478@nixpkgs.nixlore.dev>
In-Reply-To: <483886@nixpkgs.nixlore.dev>
References: <483886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483886/commits/d60a0840d4789e96edc06fbfe578dfba3611648c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index a15cec0beec7..1e4ab43fac33 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   wrapGAppsHook4,
   bashNonInteractive,
+  clinfo,
   gdk-pixbuf,
   gtk4,
   libdrm,
@@ -23,16 +24,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
-  version = "0.8.3";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CbpUg+PB4Kx8AJavXY1GorNb3KfyKl8ovY2y2658UXI=";
+    hash = "sha256-5z4IAiApUjlsSL0EX1PQH6rceeQxAD8f3CKmYO2x8gQ=";
   };
 
-  cargoHash = "sha256-+3r3FXol7FzgpaasNT3uVT+PhfoRrRNS4z1iYPiwHRM=";
+  cargoHash = "sha256-mCmAj9yLei0ZNtsBh+YeVlCmbHyT69LIHFnwbAk+Ido=";
 
   nativeBuildInputs = [
     pkg-config
@@ -69,18 +70,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   );
 
   postPatch = ''
-    substituteInPlace lact-daemon/src/system.rs \
-      --replace-fail 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
-
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'run_command("journalctl",'  'run_command("${systemdMinimal}/bin/journalctl",'
 
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'Command::new("sh")' 'Command::new("${bashNonInteractive}/bin/bash")'
 
+    substituteInPlace lact-daemon/src/server/handler.rs \
+      --replace-fail 'Command::new("clinfo")' 'Command::new("${clinfo}/bin/clinfo")'
+
     substituteInPlace lact-daemon/src/server/vulkan.rs \
       --replace-fail 'Command::new("vulkaninfo")' 'Command::new("${vulkan-tools}/bin/vulkaninfo")'
 
+    substituteInPlace lact-daemon/src/server/opencl.rs \
+      --replace-fail 'Command::new("clinfo")' 'Command::new("${clinfo}/bin/clinfo")'
+
+
     substituteInPlace lact-daemon/src/socket.rs \
       --replace-fail 'run_command("chown"' 'run_command("${coreutils}/bin/chown"'
 
