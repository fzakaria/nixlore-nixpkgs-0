From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-toolbox: relax ruamel.yaml and sphinx-tabs
Date: Thu, 21 May 2026 21:16:27 +0000
Message-ID: <522794.patch.a244258567ba@nixpkgs.nixlore.dev>
In-Reply-To: <522794@nixpkgs.nixlore.dev>
References: <522794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522794/commits/a244258567ba6952130e4bef744c72851f3a992d
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI GPT 5.4
---
 pkgs/development/python-modules/sphinx-toolbox/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
index 82328a7efd23..69cb830d922e 100644
--- a/pkgs/development/python-modules/sphinx-toolbox/default.nix
+++ b/pkgs/development/python-modules/sphinx-toolbox/default.nix
@@ -35,7 +35,8 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace \
       requirements.txt PKG-INFO pyproject.toml \
-      --replace-fail "sphinx-tabs<3.4.7,>=1.2.1" "sphinx-tabs<=3.4.7,>=1.2.1"
+      --replace-fail "sphinx-tabs<3.4.7,>=1.2.1" "sphinx-tabs<=3.5.0,>=1.2.1" \
+      --replace-fail "ruamel.yaml<=0.18.16,>=0.16.12" "ruamel.yaml<=0.19.1,>=0.16.12"
   '';
 
   build-system = [ whey ];
