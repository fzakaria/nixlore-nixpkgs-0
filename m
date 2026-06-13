From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-extras: split `man` output
Date: Sat, 13 Jun 2026 15:11:55 +0000
Message-ID: <531394.patch.a148b20f3dbd@nixpkgs.nixlore.dev>
In-Reply-To: <531394@nixpkgs.nixlore.dev>
References: <531394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531394/commits/a148b20f3dbd160cbaa26abd4d1934273e2c5081
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
out: 688K -> 380K
man: 0 -> 308K
---
 pkgs/by-name/gi/git-extras/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/git-extras/package.nix b/pkgs/by-name/gi/git-extras/package.nix
index 873577132b7c..b5f249e263ec 100644
--- a/pkgs/by-name/gi/git-extras/package.nix
+++ b/pkgs/by-name/gi/git-extras/package.nix
@@ -28,6 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   installFlags = [
     "PREFIX=${placeholder "out"}"
     "SYSCONFDIR=${placeholder "out"}/share"
