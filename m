From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: add integration tests and versionCheckHook
Date: Fri, 25 Sep 2026 12:30:39 +0000
Message-ID: <562659.c5832391594@nixpkgs.nixlore.dev>
In-Reply-To: <562659@nixpkgs.nixlore.dev>
References: <562659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562659#issuecomment-5832391594
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GabrielDougherty After having a think on this, and finding out that the full AC test suite only takes about 13 seconds, I decided that this should really go into the `postCheck` hook, and that it makes sense to execute this on every build.

Basically that would look like this:
```diff
diff --git a/pkgs/by-name/zm/zmx/package.nix b/pkgs/by-name/zm/zmx/package.nix
index 22b137dd5c8d..746fc63cb4e6 100644
--- a/pkgs/by-name/zm/zmx/package.nix
+++ b/pkgs/by-name/zm/zmx/package.nix
@@ -63,10 +63,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [
+    # only needed for postCheck
+    bats
+    python3
+    unixtools.hostname
+  ];
+
   preCheck = ''
     export ZMX_DIR="$TMPDIR/zmx-test"
   '';
 
+  postCheck = ''
+    bats test
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
       --bash <($out/bin/zmx completions bash) \
```
What do you think about that? Did I miss anything important about your way of triggering the tests?
