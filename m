From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] merman-cli: init at 0.10.0
Date: Sat, 14 Nov 2026 12:15:34 +0000
Message-ID: <570822.rc4573466810@nixpkgs.nixlore.dev>
In-Reply-To: <570822.patch.2dd976f392e3@nixpkgs.nixlore.dev>
References: <570822@nixpkgs.nixlore.dev> <570822.patch.2dd976f392e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570822#discussion_r4573466810
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merman-cli/package.nix b/pkgs/by-name/me/merman-cli/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    cp -R THIRD_PARTY_LICENSES "$doc_dir/"
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ python3 ];
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    ${lib.getExe python3} scripts/verify_cli_installation.py \

Since you have Python in your `nativeInstallCheckInputs` you can just use `python3` directly or if the script is executable and has a proper shebang you can also just run the script directly.
