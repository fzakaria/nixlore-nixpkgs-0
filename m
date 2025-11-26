From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corosync-qevice: remove with lib
Date: Wed, 26 Nov 2025 13:38:12 +0000
Message-ID: <465265.patch.1c048106fafd@nixpkgs.nixlore.dev>
In-Reply-To: <465265@nixpkgs.nixlore.dev>
References: <465265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465265/commits/1c048106fafd1cb747f80fd6e4594ec0b9910525
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync-qdevice/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
index a6bbb1a29d14..9989c7693c39 100644
--- a/pkgs/by-name/co/corosync-qdevice/package.nix
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -53,13 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "-v";
   doInstallCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Corosync Cluster Engine Qdevice";
     homepage = "https://github.com/corosync/corosync-qdevice";
     changelog = "https://github.com/corosync/corosync-qdevice/releases/tag/v${finalAttrs.version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ x123 ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ x123 ];
     mainProgram = "corosync-qdevice";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
