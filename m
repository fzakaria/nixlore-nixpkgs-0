From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 05:53:13 +0000
Message-ID: <503451.rc3038107817@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038107817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    libxcursor
> +    libx11
> +    libxtst
> +    libxkbcommon
> +    libudev-zero
> +    pango
> +    pipewire
> +    (lib.getLib stdenv.cc.cc)

I could be wrong here, but I think you would need something like `cc ? targetPackages.stdenv.cc` as inputs in order for this to work on cross build.  I've done it once [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/c9/c99sh/package.nix) if you want to use this as an example.

@acid-bong, sorry for the ping.  Could you please fact-check this since you were the reviewer of the package I referenced here?  Thanks!
