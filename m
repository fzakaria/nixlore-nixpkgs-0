From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] actionlint: switch to maintained fork, 1.7.12 -> 1.17.0
Date: Wed, 28 Oct 2026 22:20:39 +0000
Message-ID: <580257.patch.b76aa5f1ff66@nixpkgs.nixlore.dev>
In-Reply-To: <580257@nixpkgs.nixlore.dev>
References: <580257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580257/commits/b76aa5f1ff660f512ba30d62e9193dca20c24f38
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original repo's author, @rhysd, has been inactive for about 6 months as of
this writing.

The fork by @kjanat incorporates many unmerged bug fixes from the original repo
and is what the userbase is consolidating on as seen in
https://github.com/rhysd/actionlint/issues/719.
---
 pkgs/by-name/ac/actionlint/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index 0b0b0e8b388d..d08a0a1e8c09 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -4,34 +4,36 @@
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
+  pandoc,
   python3Packages,
-  ronn,
   shellcheck,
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
+  vendorHash = "sha256-PVEf1pJvwQu/2dFS0YhWoXahnTqvqmRdYjVfujjs04k=";
 
   nativeBuildInputs = [
     makeWrapper
-    ronn
     installShellFiles
+    pandoc
   ];
 
   postInstall = ''
-    ronn --roff man/actionlint.1.ronn
+    pandoc --standalone --from=markdown-smart \
+      --to=man --metadata=title:ACTIONLINT --lua-filter=man/inline-code-bold.lua \
+      --output=man/actionlint.1 man/actionlint.1.md
     installManPage man/actionlint.1
     wrapProgram "$out/bin/actionlint" \
       --prefix PATH : ${
@@ -45,13 +47,13 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/rhysd/actionlint.version=${finalAttrs.version}"
+    "-X actionlint.kjanat.dev.version=${finalAttrs.version}"
   ];
 
   meta = {
-    homepage = "https://rhysd.github.io/actionlint/";
+    homepage = "https://actionlint.kjanat.dev/";
     description = "Static checker for GitHub Actions workflow files";
-    changelog = "https://github.com/rhysd/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/kjanat/actionlint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "actionlint";
