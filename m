From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Mon, 15 Dec 2025 02:41:05 +0000
Message-ID: <470593.rc2617776294@nixpkgs.nixlore.dev>
In-Reply-To: <470593.rc2617352835@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.rc2617352835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617776294
X-GitHub-Login: yzx9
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

I saw that `--help` is still listed first, but it’s okay to remove it.

https://nixpkgs-tracker.ocfox.me/?pr=463218
