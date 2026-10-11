From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 11 Oct 2026 23:01:32 +0000
Message-ID: <438725.rc4243616525@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4243616525
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
> @@ -27,9 +31,23 @@ buildGo127Module (finalAttrs: {
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  postFixup = ''
> +    wrapProgram $out/bin/atlantis \
> +      --prefix PATH : ${
> +        lib.makeBinPath [

I think we should instead add these to the systemd services's `path` attribute instead of wrapping the binary as that gives users more flexibility, right?
