From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 14 Jan 2026 09:51:12 +0000
Message-ID: <471712.rc2689734552@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2689256696@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2689256696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2689734552
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    cp -r $src/librelane/examples $site_packages/librelane/
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/librelane \
> +      --suffix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [

I removed buildInputs.
