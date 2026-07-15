From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkShell: don't allow substitutes by default
Date: Wed, 15 Jul 2026 01:06:08 +0000
Message-ID: <542022.patch.2ddd87e93bb3@nixpkgs.nixlore.dev>
In-Reply-To: <542022@nixpkgs.nixlore.dev>
References: <542022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542022/commits/2ddd87e93bb34b4cb5075d797754cebda5a168f4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkshell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index d1c3d13491e6..836112626351 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -60,5 +60,6 @@ lib.extendMkDerivation {
         '';
 
       preferLocalBuild = attrs.preferLocalBuild or true;
+      allowSubstitutes = attrs.allowSubstitutes or false;
     };
 }
