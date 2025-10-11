From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 02:49:28 +0000
Message-ID: <444748.rc2422427534@nixpkgs.nixlore.dev>
In-Reply-To: <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422427534
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 tt-oops/tt-oops.sh $out/bin/tt-oops
> +    wrapProgram "$out/bin/tt-oops" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [

It looks like it has a bunch of extra optional dependencies.

https://github.com/tenstorrent/tt-system-tools/blob/16d44c072ff1a18ef2af95c1c49f9fdad2eaddef/tt-oops/tt-oops.sh#L91-L130

As well as some unlisted ones, like `ethtool`, `lshw` and `lsusb`.

None needed?
