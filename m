From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.castor: fix shell completions
Date: Thu, 15 Oct 2026 15:27:56 +0000
Message-ID: <574504.patch.07626b2978fc@nixpkgs.nixlore.dev>
In-Reply-To: <574504@nixpkgs.nixlore.dev>
References: <574504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574504/commits/07626b2978fcdd3f277f84d723abdeb83d3372f1
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/castor/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index d9b33869413f..2fc870a0194c 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   installShellFiles,
   php,
+  stdenv,
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -26,12 +27,15 @@ php.buildComposerProject2 (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # install shell completions
-  postInstall = ''
+  # castor loads castor.php from the working directory, so generate the
+  # completions outside the source tree to prevent it
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    pushd "$(mktemp -d)"
     installShellCompletion --cmd castor \
       --bash <(php $out/bin/castor completion bash) \
       --fish <(php $out/bin/castor completion fish) \
       --zsh <(php $out/bin/castor completion zsh)
+    popd
   '';
 
   doInstallCheck = true;
