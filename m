From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappimage: add dev output
Date: Sun, 14 Jun 2026 23:58:22 +0000
Message-ID: <524183.rc3410468291@nixpkgs.nixlore.dev>
In-Reply-To: <524183.rc3302308576@nixpkgs.nixlore.dev>
References: <524183@nixpkgs.nixlore.dev> <524183.rc3302308576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524183#discussion_r3410468291
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -70,6 +75,16 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SYSTEM_XZ=1"
>    ];
>  
> +  postInstall = ''
> +    # somehow files are installed in both outputs and the fixup hooks fail...
> +    mv $dev/include/appimage/* $out/include/appimage

They should, and normally would be, but it looks like their upstream cmake files don't consistently use CMAKE_INSTALL_INCLUDEDIR, so when we specify that on our end we end up with headers in multiple places. I opened a [PR](https://github.com/AppImageCommunity/libappimage/pull/209) to fix that upstream, but I think this workaround is probably fine for now - the headers all get moved to $dev during the fixup phase anyway.
