From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] replaceVarsWith: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 16:53:01 +0000
Message-ID: <552709.patch.0ab9b043f6e9@nixpkgs.nixlore.dev>
In-Reply-To: <552709@nixpkgs.nixlore.dev>
References: <552709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552709/commits/0ab9b043f6e9c455294ce7316ad2241353acae6d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/replace-vars/replace-vars-with.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index d4e126157c7f..340c37186908 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -81,6 +81,8 @@ let
     dontUnpack = true;
     preferLocalBuild = true;
     allowSubstitutes = false;
+    strictDeps = true;
+    __structuredAttrs = true;
 
     buildPhase = ''
       runHook preBuild
