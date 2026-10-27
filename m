From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdotool: add missing meta; add updateScript
Date: Tue, 27 Oct 2026 14:03:44 +0000
Message-ID: <579667.patch.7e0b25b8dab7@nixpkgs.nixlore.dev>
In-Reply-To: <579667@nixpkgs.nixlore.dev>
References: <579667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579667/commits/7e0b25b8dab7885f5a1ecfd3e9cd5789d780f964
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdotool/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
index bb91d11aad9b..9875318795c4 100644
--- a/pkgs/by-name/kd/kdotool/package.nix
+++ b/pkgs/by-name/kd/kdotool/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
+  nix-update-script,
   rustPlatform,
   pkg-config,
   dbus,
@@ -23,10 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dbus ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "xdotool clone for KDE Wayland";
     homepage = "https://github.com/jinliu/kdotool";
+    changelog = "https://github.com/jinliu/kdotool/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kotatsuyaki ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    platforms = lib.platforms.linux;
+    mainProgram = "kdotool";
   };
 })
