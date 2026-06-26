From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {stdenv,darwin.*,apple-sdk,ld64}: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 13:34:30 +0000
Message-ID: <535508.rc3481718155@nixpkgs.nixlore.dev>
In-Reply-To: <535508.rc3481141214@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev> <535508.rc3481141214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508#discussion_r3481718155
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
> @@ -28,26 +28,24 @@ let
> [...]
>        ];
>        ArchitectureSetting = "ARCHS_STANDARD";
>      }
>      {
>        Identifier = "Universal";
>        Type = "Architecture";
> -      Name = "Universal (Apple Silicon, 64-bit Intel)";
> +      Name = "Universal (Apple Silicon)";

Yeah… I don’t really know what to do here. Theoretically removing the definition entirely might break people’s downstream build systems, I think (although I’m sceptical of how much actually looks at these). In actual Xcode, this includes i386 as well, so we’re already subsetting it (and given i386 support was dropped long ago, that means it’s probably not actually being used by anything, but…).

We should probably just adjust these again later to whatever Xcode does once x86 support is dropped from the SDK.
