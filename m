From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: 4.27.1 -> 4.28.2
Date: Fri, 05 Dec 2025 08:56:19 +0000
Message-ID: <468036.rc2591900711@nixpkgs.nixlore.dev>
In-Reply-To: <468036.patch.0874a60a68f6@nixpkgs.nixlore.dev>
References: <468036@nixpkgs.nixlore.dev> <468036.patch.0874a60a68f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468036#discussion_r2591900711
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
> @@ -42,22 +41,23 @@ buildGoModule rec {
> [...]
> -  };
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };

Isn't needed.
```suggestion
```
