From: "Lily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Tue, 08 Sep 2026 22:16:46 +0000
Message-ID: <561437.patch.bc8f98055c43@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437/commits/bc8f98055c432aed98c718288c2491b18161eeb6
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhysd/actionlint/issues/719#issuecomment-5526734416

due to inactivity on the original actionlint repo, a volunteer (@kjanat) stepped up to maintain a fork (thank you for doing this!)

the currently maintained fork is at https://github.com/kjanat/actionlint

changes: https://github.com/kjanat/actionlint/blob/master/CHANGELOG.md (includes divider for all changes new since last upstream release)

however, consensus has not been established yet among other distros, with arch being the only other distro on this fork, and calling it actionlint-kjanat. most distros are still packaging 1.7.12

open points for discussion:
* what establishes consensus for kjanat's fork being the "canonical" one? see above note, and [current state of repology](https://repology.org/projects/?search=actionlint&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=)
* should actionlint itself be updated to point at the fork, or should there be a new package named after the fork instead?

nice to have (but not required for merge):
* pandoc>=3.8 - https://github.com/NixOS/nixpkgs/issues/461018
---
 pkgs/by-name/ac/actionlint/package.nix | 62 +++++++++++++++++++-------
 1 file changed, 47 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index 0b0b0e8b388d..4c5c6ea94aeb 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -5,34 +5,70 @@
   installShellFiles,
   makeWrapper,
   python3Packages,
-  ronn,
+  pandoc,
   shellcheck,
+  nix-update-script,
+  gitMinimal,
+  bash,
+  zsh,
+  fish,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "actionlint";
-  version = "1.7.12";
+  version = "1.17.0";
 
   subPackages = [ "cmd/actionlint" ];
 
   src = fetchFromGitHub {
-    owner = "rhysd";
+    owner = "kjanat";
     repo = "actionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mACSb3sYQtkijzk10mPi2ndy3zakonW1jlU7D/DV+SM=";
+    hash = "sha256-OA6Pzb/DVh3wcF/KFdnAtALBO2YSsch/L28EzZnLxqM=";
   };
 
-  vendorHash = "sha256-bPhjeC6xcemV4KZx+Kc/Wbdz6Be6WsiolFTrJ7TURA0=";
+  env.CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X actionlint.kjanat.dev.version=${finalAttrs.version}"
+    "-X actionlint.kjanat.dev.installedFrom=Nix"
+  ];
+
+  vendorHash = "sha256-PVEf1pJvwQu/2dFS0YhWoXahnTqvqmRdYjVfujjs04k=";
 
   nativeBuildInputs = [
     makeWrapper
-    ronn
+    pandoc
     installShellFiles
   ];
 
+  nativeCheckInputs = [
+    gitMinimal
+    bash
+    zsh
+    fish
+    shellcheck
+    python3Packages.pyflakes
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    go test . ./cmd/... ./internal/...
+    runHook postCheck
+  '';
+
   postInstall = ''
-    ronn --roff man/actionlint.1.ronn
+    make man/actionlint.1 PANDOC='pandoc --standalone --from=markdown-smart ${
+      if lib.versionOlder pandoc.version "3.8" then "--no-highlight" else "--syntax-highlighting=none"
+    }'
     installManPage man/actionlint.1
+    installShellCompletion --cmd actionlint \
+      --bash <("$out/bin/actionlint" -completion bash) \
+      --zsh <("$out/bin/actionlint" -completion zsh) \
+      --fish <("$out/bin/actionlint" -completion fish)
+    install -Dm644 actionlint.schema.json "$out/share/actionlint/actionlint.schema.json"
     wrapProgram "$out/bin/actionlint" \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -42,18 +78,14 @@ buildGoModule (finalAttrs: {
       }
   '';
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/rhysd/actionlint.version=${finalAttrs.version}"
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://rhysd.github.io/actionlint/";
+    homepage = "https://kjanat.github.io/actionlint/";
     description = "Static checker for GitHub Actions workflow files";
-    changelog = "https://github.com/rhysd/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/kjanat/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ voidlily ];
     mainProgram = "actionlint";
   };
 })
