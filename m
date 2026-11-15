From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 21:59:53 +0000
Message-ID: <588386.rc4580423779@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4580423779
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,205 @@
> [...]
> +        (replaceVars ./tzdata-1.19.patch {
> +          inherit tzdata;
> +        })
> +        ./remove-tools-1.11.patch
> +      ]
> +      ++ extraPatches
> +      # Rebuild avoidance
> +      ++ [ ./go-env-go_ldso.patch ];

```suggestion
      patches = [
        (replaceVars ./iana-etc-1.25.patch {
          iana = iana-etc;
        })
        # Patch the mimetype database location which is missing on NixOS.
        # but also allow static binaries built with NixOS to run outside nix
        (replaceVars ./mailcap-1.17.patch {
          inherit mailcap;
        })
        # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
        # that run outside a nix server
        (replaceVars ./tzdata-1.19.patch {
          inherit tzdata;
        })
        ./remove-tools-1.11.patch
      ]
      ++ patches
      # Rebuild avoidance
      ++ [ ./go-env-go_ldso.patch ];
```
