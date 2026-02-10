From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: fix build with gcc 15
Date: Tue, 10 Feb 2026 23:11:21 +0000
Message-ID: <489238.patch.e85c15a0beaa@nixpkgs.nixlore.dev>
In-Reply-To: <489238@nixpkgs.nixlore.dev>
References: <489238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489238/commits/e85c15a0beaa06b3308559fbe8919d9ced96614a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
index c0abd60a280a..3c642fc40163 100644
--- a/pkgs/by-name/rc/rc/package.nix
+++ b/pkgs/by-name/rc/rc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   pkgsStatic,
   byacc,
   ed,
@@ -44,6 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/rakitzis/rc/commit/2bab312ea11cb77d2654a731357842971c0b5d18.patch";
+      hash = "sha256-LpnrsvJH/0CRS0bCgoZT2Dkac6AZH8DZIPU4MQ5MP0I=";
+    })
+  ];
+
   # TODO: think on a less ugly fixup
   postPatch = ''
     ed -v -s Makefile << EOS
