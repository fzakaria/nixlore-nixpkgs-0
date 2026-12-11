From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kora-icon-theme: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:35:36 +0000
Message-ID: <600704.patch.639a19a3a963@nixpkgs.nixlore.dev>
In-Reply-To: <600704@nixpkgs.nixlore.dev>
References: <600704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600704/commits/639a19a3a9634d037d6c3e847c3cd4027e83bfe5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kora-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
index 61f11515f6f8..405aedf74dbc 100644
--- a/pkgs/by-name/ko/kora-icon-theme/package.nix
+++ b/pkgs/by-name/ko/kora-icon-theme/package.nix
@@ -20,8 +20,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-Oralfx5MzCzkx+c+zwtFp8q83oKrNINd/PmVeugNKGo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
   ];
 
   propagatedBuildInputs = [
