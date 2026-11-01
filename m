From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 22:12:26 +0000
Message-ID: <581955.rc4437569533@nixpkgs.nixlore.dev>
In-Reply-To: <581955.rc4437551758@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.rc4437551758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437569533
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
> @@ -24,6 +24,9 @@ buildGoModule (finalAttrs: {
>      substituteInPlace $out/lib/systemd/system/acme-dns.service --replace-fail "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
>    '';
>  
> +  # tests fail in the Darwin sandbox due to an attempt to access /etc/protocols
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Linux will rebuild too due to the `preCheck = ""`, but other packages with same approach did the same. Should be fine.
