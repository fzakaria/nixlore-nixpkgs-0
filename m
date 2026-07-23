From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Thu, 23 Jul 2026 13:58:15 +0000
Message-ID: <521006.rc3638677599@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3638677599
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,68 +9,94 @@
> [...]
> +      --prefix PYTHONPATH : "$out/${pythonenv.sitePackages}:${pythonenv}/${pythonenv.sitePackages}" \
> +      --prefix LD_LIBRARY_PATH : "$out/lib" \
> +      --inherit-argv0
> +    wrapProgram $out/lib/systemd/system-generators/netplan \
> +      --argv0 /etc/systemd/system-generators/netplan
>    '';
>  
>    makeFlags = [

You can remove the makeFlags and use mesonFlags instead.
