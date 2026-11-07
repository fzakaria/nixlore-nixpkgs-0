From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtdev: enable strictDeps, enable structuredAttrs
Date: Sat, 07 Nov 2026 23:49:27 +0000
Message-ID: <584745.patch.258025b68f0e@nixpkgs.nixlore.dev>
In-Reply-To: <584745@nixpkgs.nixlore.dev>
References: <584745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584745/commits/258025b68f0e8feb56277d7110244f00a1038fc6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtdev/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mt/mtdev/package.nix b/pkgs/by-name/mt/mtdev/package.nix
index b3c7a678c755..fb60d17f8db9 100644
--- a/pkgs/by-name/mt/mtdev/package.nix
+++ b/pkgs/by-name/mt/mtdev/package.nix
@@ -17,11 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optional stdenv.hostPlatform.isFreeBSD evdev-proto;
 
+  strictDeps = true;
+
   passthru.updateScript = gitUpdater {
     url = "https://bitmath.org/git/mtdev.git";
     rev-prefix = "v";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://bitmath.org/code/mtdev/";
     description = "Multitouch Protocol Translation Library";
