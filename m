From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.3.0
Date: Fri, 14 Aug 2026 15:11:23 +0000
Message-ID: <541013.rc3784945684@nixpkgs.nixlore.dev>
In-Reply-To: <541013.patch.f8cf3ec64d03@nixpkgs.nixlore.dev>
References: <541013@nixpkgs.nixlore.dev> <541013.patch.f8cf3ec64d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541013#discussion_r3784945684
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # memory if run in parallel on many cores.
> +  checkFlags = [ "--test-threads=4" ];
> +
> +  postFixup = ''
> +    # By default it wants to write to $out/amber-lsp-resources
> +    wrapProgram $out/bin/amber-lsp \
> +      --run '
> +        export AMBER_LSP_RESOURCES_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/amber-lsp-resources"

Note for the future reviewers: this cannot be changed to use `--set-default` because `--set-default` wouldn't expand `XDG_DATA_HOME`
