From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildVscode: add extraPostPatch argument
Date: Fri, 20 Nov 2026 21:17:11 +0000
Message-ID: <591002.patch.f8516a46788d@nixpkgs.nixlore.dev>
In-Reply-To: <591002@nixpkgs.nixlore.dev>
References: <591002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591002/commits/f8516a46788de3c8e8024bf4d46616a597503e27
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0d4f23929221..19918a547544 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -77,6 +77,8 @@
 
   extraNativeBuildInputs ? [ ],
 
+  extraPostPatch ? "",
+
   # Customize FHS environment
   # Function that takes default buildFHSEnv arguments and returns modified arguments
   customizeFHSEnv ? args: args,
@@ -492,7 +494,8 @@ stdenv.mkDerivation (
           ''
             chmod +x ${vscodeRipgrep}
           ''
-      );
+      )
+      + extraPostPatch;
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux (
       ''
