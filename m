From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunster: 0.9.0 -> 0.14.0
Date: Tue, 03 Mar 2026 20:53:25 +0000
Message-ID: <445285.c3993477614@nixpkgs.nixlore.dev>
In-Reply-To: <445285@nixpkgs.nixlore.dev>
References: <445285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445285#issuecomment-3993477614
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase.

I agree with @diniamo here.

This is a diff that achieves what this:

```patch
diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
index 88d75ed0fe72..3108f036121e 100644
--- a/pkgs/by-name/bu/bunster/package.nix
+++ b/pkgs/by-name/bu/bunster/package.nix
@@ -2,7 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  go,
   versionCheckHook,
+  makeBinaryWrapper,
   nix-update-script,
   util-linux,
 }:
@@ -20,9 +22,20 @@ buildGoModule rec {
 
   vendorHash = "sha256-Npm4LEINzeAf8qof0Sp86MIxA3uPRjdkMTHn+gtQrfQ=";
 
+  buildInputs = [
+    makeBinaryWrapper
+  ];
+
   nativeCheckInputs = [ util-linux ];
   checkFlags = [ "-skip=TestBunster/tests/(conditionals|builtins|01)" ];
 
+  # bunster uses Go at runtime to build native binaries
+  allowGoReference = true;
+  postInstall = ''
+    wrapProgram $out/bin/bunster \
+      --prefix PATH : "${lib.makeBinPath [ go ]}"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";

```
