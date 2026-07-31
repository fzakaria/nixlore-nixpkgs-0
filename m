From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 14:17:11 +0000
Message-ID: <547493.rc3691048264@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3687207262@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3687207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3691048264
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # Included because tests write to the $HOME directory
> +  # and afterwards read the files back to verify the result
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  postInstall = ''

Ah, you probably did mean a `for` loop because I wrapped 2 binaries here?

If that understanding is correct, then that is no longer the case. I trimmed it down to only the required binary for the vim plugin.
