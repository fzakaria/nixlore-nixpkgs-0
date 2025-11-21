From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Fri, 21 Nov 2025 21:21:52 +0000
Message-ID: <458544.rc2550989435@nixpkgs.nixlore.dev>
In-Reply-To: <458544.rc2550963799@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev> <458544.rc2550963799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#discussion_r2550989435
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -8,23 +8,33 @@
> [...]
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  # redirect tests writing to /tmp
> +  preCheck = ''
> +    export TMPDIR=$(mktemp -d)
> +  '';
> +

@GaetanLepage The tests try to write to `/tmp/`. Would making `$HOME` writable help with that? Unless I'm misunderstanding the docs here: https://nixos.org/manual/nixpkgs/stable/#writable-tmpdir-as-home.sh

Upstream said `TMPDIR` needs to be set to something writeable.
