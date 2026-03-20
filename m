From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: fix never updated package
Date: Fri, 20 Mar 2026 20:37:15 +0000
Message-ID: <501557.c4100829070@nixpkgs.nixlore.dev>
In-Reply-To: <501557@nixpkgs.nixlore.dev>
References: <501557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501557#issuecomment-4100829070
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure, you're actually executing the binary installed via nixpkgs?

With the following changes:

```diff
   stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';

-  nativeCheckInputs = [
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  versionCheckProgram = "${placeholder "out"}/bin/pass-cli";
-  versionCheckProgramArg = "--version";

   passthru = {
     sources = {
```

The `versionCheckHook` passed just fine

```
pass-cli-macos-aarch64> structuredAttrs is enabled
pass-cli-macos-aarch64>
pass-cli-macos-aarch64> trying https://proton.me/download/pass-cli/1.6.1/pass-cli-macos-aarch64
pass-cli-macos-aarch64>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
pass-cli-macos-aarch64>                                  Dload  Upload  Total   Spent   Left   Speed
pass-cli-macos-aarch64> 100 34.11M 100 34.11M   0      0 29.28M      0   00:01   00:01         19.17M
proton-pass-cli> Using versionCheckHook
proton-pass-cli> Running phase: patchPhase
proton-pass-cli> Running phase: updateAutotoolsGnuConfigScriptsPhase
proton-pass-cli> Running phase: configurePhase
proton-pass-cli> no configure script, doing nothing
proton-pass-cli> Running phase: buildPhase
proton-pass-cli> no Makefile or custom buildPhase, doing nothing
proton-pass-cli> Running phase: installPhase
proton-pass-cli> Running phase: fixupPhase
proton-pass-cli> checking for references to /nix/var/nix/builds/nix-49579-701270550/ in /nix/store/irqn5ary7x6cni6xzz18wwbfb0gcili9-proton-pass-cli-1.6.1...
proton-pass-cli> patching script interpreter paths in /nix/store/irqn5ary7x6cni6xzz18wwbfb0gcili9-proton-pass-cli-1.6.1
proton-pass-cli> stripping (with command strip and flags -S) in  /nix/store/irqn5ary7x6cni6xzz18wwbfb0gcili9-proton-pass-cli-1.6.1/bin
proton-pass-cli> Running phase: installCheckPhase
proton-pass-cli> Executing versionCheckPhase
proton-pass-cli> Successfully managed to find version 1.6.1 in the output of the command /nix/store/irqn5ary7x6cni6xzz18wwbfb0gcili9-proton-pass-cli-1.6.1/bin/pass-cli --version
proton-pass-cli> Proton Pass CLI 1.6.1 (0977a19)
proton-pass-cli> Finished versionCheckPhase
proton-pass-cli> no Makefile or custom installCheckPhase, doing nothing
```
