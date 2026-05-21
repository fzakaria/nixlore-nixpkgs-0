From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.prettier.prettier-vscode: remove double nodejs dependency
Date: Thu, 21 May 2026 10:10:06 +0000
Message-ID: <522606.patch.4943b95e8ce5@nixpkgs.nixlore.dev>
In-Reply-To: <522606@nixpkgs.nixlore.dev>
References: <522606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522606/commits/4943b95e8ce5e801880ddc59d7bddaece00540b6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/prettier.prettier-vscode/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
index 41fdc17e69f4..f77a65d1a93d 100644
--- a/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchNpmDeps,
   libsecret,
-  nodejs,
   nodejs-slim,
   npmHooks,
   pkg-config,
@@ -37,7 +36,8 @@ let
     ];
 
     nativeBuildInputs = [
-      nodejs
+      nodejs-slim
+      nodejs-slim.npm
       nodejs-slim.python
       npmHooks.npmConfigHook
     ]
