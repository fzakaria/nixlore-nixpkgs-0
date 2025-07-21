From: "Zuruuh" <zuruh.dev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: include the `tokenizer` extension
Date: Mon, 21 Jul 2025 08:41:41 +0000
Message-ID: <427092.patch.1b51145e3965@nixpkgs.nixlore.dev>
In-Reply-To: <427092@nixpkgs.nixlore.dev>
References: <427092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427092/commits/1b51145e3965cb39c6ec81090f2a20a65d3a36be
X-GitHub-Login: Zuruuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index 1ca6d5454213..dc21ef689e72 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -21,7 +21,14 @@ php.buildComposerProject2 (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  php = php.withExtensions ({ all, ... }: with all; [ mbstring ]);
+  php = php.withExtensions (
+    { all, ... }:
+    with all;
+    [
+      mbstring
+      tokenizer
+    ]
+  );
 
   postInstall = ''
     installShellCompletion --cmd phpactor \
