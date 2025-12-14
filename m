From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:36:49 +0000
Message-ID: <470593.rc2617352835@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617352835
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/hibp.nix b/pkgs/tools/security/gopass/hibp.nix
> @@ -32,7 +41,18 @@ buildGoModule (finalAttrs: {
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    gopass
> +  ];
> +  versionCheckProgramArg = "--version";

This is the default nowadays, since:

- https://github.com/NixOS/nixpkgs/pull/463218
