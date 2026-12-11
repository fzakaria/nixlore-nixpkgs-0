From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] papirus-maia-icon-theme: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:35:38 +0000
Message-ID: <600704.patch.b85dda1a3069@nixpkgs.nixlore.dev>
In-Reply-To: <600704@nixpkgs.nixlore.dev>
References: <600704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600704/commits/b85dda1a306943f86d5289dbbbac3816901ae777
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-maia-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
index 59192814017d..d95b3bbf3261 100644
--- a/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
+++ b/pkgs/by-name/pa/papirus-maia-icon-theme/package.nix
@@ -20,9 +20,13 @@ stdenv.mkDerivation {
     sha256 = "0d6lvdg5nw5wfaq8lxszcws174vg12ywkrqzn6czimhmhp48jf5p";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
   ];
 
   propagatedBuildInputs = [
