From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nrfutil: set envvar in wrapper to point at jlink library
Date: Sat, 06 Sep 2025 13:47:49 +0000
Message-ID: <440671.patch.08ce46d8c269@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671/commits/08ce46d8c26958c22d447ed33a9867f307844a4b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 66b597809972..8d28d56e78f0 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -96,7 +96,9 @@ symlinkJoin {
   nativeBuildInputs = [ makeWrapper ];
 
   postBuild = ''
-    wrapProgram $out/bin/nrfutil --prefix PATH ":" "$out/bin"
+    wrapProgram $out/bin/nrfutil \
+      --prefix PATH ":" "$out/bin" \
+      --set NRF_JLINK_DLL_PATH "${segger-jlink-headless}/lib/libjlinkarm.so"
   '';
 
   passthru = {
