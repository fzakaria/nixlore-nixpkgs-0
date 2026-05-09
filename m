From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopewars: fix build with strict msgfmt
Date: Sat, 09 May 2026 09:55:37 +0000
Message-ID: <518341.patch.0df999c623ec@nixpkgs.nixlore.dev>
In-Reply-To: <518341@nixpkgs.nixlore.dev>
References: <518341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518341/commits/0df999c623ec039dd78efcdd44bea5dd245afdee
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopewars/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
index 7b9dea613aed..0722c693adf1 100644
--- a/pkgs/by-name/do/dopewars/package.nix
+++ b/pkgs/by-name/do/dopewars/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./0002-fix_gcc15.patch
   ];
 
+  preConfigure = ''
+    substituteInPlace po/Makefile.in.in \
+      --replace-fail '$(GMSGFMT) -c --statistics --verbose' '$(GMSGFMT) --statistics --verbose'
+  '';
+
   # run dopewars with -f so that it finds its scoreboard file in ~/.local/share
   postInstall = ''
     wrapProgram $out/bin/dopewars \
