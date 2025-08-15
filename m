From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 08:03:18 +0000
Message-ID: <433639.rc2278496784@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2276494564@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2276494564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278496784
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postPatch = ''
> +    patchShebangs scripts/trace.pl scripts/ctags.sh scripts/sparse.py
> +  '';
> +
> +  mesonFlags = [
> +    "-Ddocs=disabled"
> +    "-Dlibnvme=disabled"
> +    "-Dprofiling=false"

It *should* be installed into $out/share/doc fairly automatically for you. If that doesn't happen then you might need to manually install them. 

It might also be a good idea to split docs out to their own output: see [Nixpkgs manual, "Multiple-output packages"](https://ryantm.github.io/nixpkgs/stdenv/multiple-output/)
