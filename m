From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Tue, 03 Mar 2026 01:39:57 +0000
Message-ID: <494611.rc2875580382@nixpkgs.nixlore.dev>
In-Reply-To: <494611.rc2874634557@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev> <494611.rc2874634557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#discussion_r2875580382
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "prefix="
> +    "bindir=/bin"
> +    "waddir=/share/games/doom"
> +    "docdir=/share/doc/${finalAttrs.pname}"

pname should not be used for anything else than what it has been designed for. Overriding it should not alter the output of the build. In this case you might potentially break the build... And my suggestion is preventing that. In other words, overriding pname should not cause any rebuild. There won't be any collision. If you override any of the other attribute, it will most likely cause a rebuild and therefore a different `/nix/store/...` path.
