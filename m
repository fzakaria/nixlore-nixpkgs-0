From: "Stig Brautaset" <stig@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Mon, 10 Aug 2026 16:13:18 +0000
Message-ID: <551184.patch.62b22a6d81ad@nixpkgs.nixlore.dev>
In-Reply-To: <551184@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184/commits/62b22a6d81adfacfc78a07d5106b6a053e06ec6d
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CircleCI-Public/circleci-cli/releases/tag/v1.0.48571

The 1.x release is a major rewrite. Adapt the recipe accordingly:
- restrict `subPackages` to `./cmd/circleci` (new repo layout adds
  unrelated `cmd/cloudsmith`, `cmd/packagecloud`, `cmd/virustotal`)
- update `ldflags`: version var moved to `main.version`; `Commit` and
  `packageManager` vars are gone
- drop the `mv circleci-cli → circleci` in `postInstall`: binary is
  now built directly as `circleci`
- add fish completion and man page generation (both new in 1.x)
- update `homepage` to https://cli.circleci.com

Assisted-by: ECA (anthropic/claude-sonnet-4-5)
---
 pkgs/by-name/ci/circleci-cli/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 8f7e6e615fe1..82c0bf79e1a9 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -7,16 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "circleci-cli";
-  version = "0.1.38646";
+  version = "1.0.48571";
 
   src = fetchFromGitHub {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-n+pt2pGKsRvR4fGDnXypfGB/Xm1euVWjH4fEJSHaHj4=";
+    sha256 = "sha256-doBByvNJG3BIF/+zepBeOm+ZcB+g/nx6W7A8zovJToc=";
   };
 
-  vendorHash = "sha256-K8Nm6lEHergDFMINJuyJn8tw/4cd6gp30nJbddRJCIE=";
+  vendorHash = "sha256-YYyHAGWMiCzjjW1wY9f8IKs0ZICOnA7RWVpruhR9dI8=";
+
+  subPackages = [ "cmd/circleci" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -25,17 +27,17 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/CircleCI-Public/circleci-cli/version.Version=${finalAttrs.version}"
-    "-X github.com/CircleCI-Public/circleci-cli/version.Commit=${finalAttrs.src.rev}"
-    "-X github.com/CircleCI-Public/circleci-cli/version.packageManager=nix"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   postInstall = ''
-    mv $out/bin/circleci-cli $out/bin/circleci
-
     installShellCompletion --cmd circleci \
-      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash --skip-update-check) \
-      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh --skip-update-check)
+      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash) \
+      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh) \
+      --fish <(HOME=$TMPDIR $out/bin/circleci completion fish)
+
+    HOME=$TMPDIR $out/bin/circleci man --output $TMPDIR/circleci.1
+    installManPage $TMPDIR/circleci.1
   '';
 
   meta = {
@@ -47,6 +49,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [ stig ];
     mainProgram = "circleci";
     license = lib.licenses.mit;
-    homepage = "https://circleci.com/";
+    homepage = "https://cli.circleci.com";
   };
 })
