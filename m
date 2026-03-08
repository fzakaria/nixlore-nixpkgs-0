From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow local networking when using iserv-proxy
Date: Sun, 08 Mar 2026 10:42:50 +0000
Message-ID: <497113.rc2901665653@nixpkgs.nixlore.dev>
In-Reply-To: <497113.patch.26f809bd670b@nixpkgs.nixlore.dev>
References: <497113@nixpkgs.nixlore.dev> <497113.patch.26f809bd670b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497113#discussion_r2901665653
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -959,6 +960,9 @@ lib.fix (
>          ''}
>        '';
>  
> +      # iserv-proxy needs local network access
> +      ${if __darwinAllowLocalNetworking then "__darwinAllowLocalNetworking" else null} = true;

Would be more consistent to put this into the `optionalAttrs` block at the bottom of the file.
