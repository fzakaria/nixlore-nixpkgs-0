From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 11:40:26 +0000
Message-ID: <536489.rc3512715030@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511227908@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511227908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3512715030
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2672,6 +2672,8 @@ with pkgs;
>      openrgb-plugin-hardwaresync
>    ];
>  
> +  openscadPackages = dontRecurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });

I suppose I do, because of the tests, right? I am not entirely sure I know the real implications of `dontRecurseIntoAttrs`, I know it's kind of a "Do not enter" for a top level builder, so my first guess would be that it shouldn't be there, but then I saw that `python3Packages` had it so I thought "well, it must do something".

Now that I think about it, maybe it has it because there are so many python packages it wouldn't be convenient for all of them to be built automatically?
