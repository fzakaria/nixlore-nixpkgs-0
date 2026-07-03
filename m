From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grok-build: init @ 0.2.82
Date: Fri, 03 Jul 2026 17:34:32 +0000
Message-ID: <538004.rc3521236467@nixpkgs.nixlore.dev>
In-Reply-To: <538004.rc3519507248@nixpkgs.nixlore.dev>
References: <538004@nixpkgs.nixlore.dev> <538004.rc3519507248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538004#discussion_r3521236467
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests = {
> +      version = testers.testVersion {
> +        package = grok-build;
> +        version = "grok ${finalAttrs.version}";

Yeah, this is a redundancy, looking at it a bit more. Missed that. :upside_down_face: 

(also didn't register that there's, like, *another* place to put tests (the `nativeInstallCheckInputs`)
