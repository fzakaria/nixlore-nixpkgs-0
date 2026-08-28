From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Fri, 28 Aug 2026 16:26:15 +0000
Message-ID: <545384.rc3882232583@nixpkgs.nixlore.dev>
In-Reply-To: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev> <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#discussion_r3882232583
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -48,14 +48,57 @@ in
> [...]
> +        value = {
> +          d = {
> +            inherit (cfg) user group;
> +            mode = cfg.libraryPermissions;
> +          };
> +        };
> +      }) cfg.libraryPaths
> +    );

```suggestion
    // lib.genAttrs cfg.libraryPaths (_: {
      d = {
        inherit (cfg) user group;
        mode = cfg.libraryPermissions;
      };
    });
```
