From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpaste: Configure update script
Date: Fri, 25 Sep 2026 17:15:53 +0000
Message-ID: <563510.rc4106911569@nixpkgs.nixlore.dev>
In-Reply-To: <563510.patch.8351205c92cb@nixpkgs.nixlore.dev>
References: <563510@nixpkgs.nixlore.dev> <563510.patch.8351205c92cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563510#discussion_r4106911569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
> @@ -78,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --subst-var-by typelibDir "${placeholder "out"}/lib/girepository-1.0"
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

You can use `passthru.updateScript = directoryListingUpdater { pname = "GPaste"; };`
