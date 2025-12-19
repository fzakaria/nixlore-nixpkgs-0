From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: fix sandbox-related versionCheck breakage on darwin
Date: Fri, 19 Dec 2025 17:12:46 +0000
Message-ID: <472452.patch.77f10837e697@nixpkgs.nixlore.dev>
In-Reply-To: <472452@nixpkgs.nixlore.dev>
References: <472452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472452/commits/77f10837e69733b23dd501a27943a2a292da50c2
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index f2e1aa9663fe..5b51f5d50c99 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -264,6 +264,10 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))
+  '';
+
   postInstall = ''
     # Use a standard font
     mkdir -p $out/share/mpv
