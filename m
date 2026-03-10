From: "Viena" <169875752+devnchill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootdev-cli: fix build
Date: Tue, 10 Mar 2026 08:47:10 +0000
Message-ID: <498487.patch.6876b11837fa@nixpkgs.nixlore.dev>
In-Reply-To: <498487@nixpkgs.nixlore.dev>
References: <498487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498487/commits/6876b11837fa635fb1f53b953eae94db0376929b
X-GitHub-Login: devnchill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootdev-cli/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
index e3f5512dd761..7ff55a828bb8 100644
--- a/pkgs/by-name/bo/bootdev-cli/package.nix
+++ b/pkgs/by-name/bo/bootdev-cli/package.nix
@@ -33,10 +33,9 @@ buildGoModule (finalAttrs: {
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd bootdev \
-      --bash <($out/bin/bootdev completion bash) \
-      --zsh <($out/bin/bootdev completion zsh) \
-      --fish <($out/bin/bootdev completion fish)
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd bootdev --"$shell" <($out/bin/bootdev completion "$shell")
+    done
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
