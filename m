From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 13:07:18 +0000
Message-ID: <438127.rc2404477151@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404477151
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +            };
> +            wantedBy = targets;
> +            wants = targets;
> +          };
> +        };
> +    in
> +    mkIf cfg.enable {
> +      assertions = mkMerge (map mkAssertions (attrNames cfg.interfaces));

Instead of creating a bunch of assertions with functions and whatnot, would it be easier to just have two accumulated ones?

```suggestion
      assertions = [
        {
          assertion = (lib.filterAttrs (_: i: i.uplinkKbps == null) cfg.interfaces) == { };
          message = "Setting `uplinkKbps` needs to be set in either top level or interface settings";
        }
        {
          assertion = (lib.filterAttrs (_: i: i.downlinkKbps == null) cfg.interfaces) == { };
          message = "Setting `downlinkKbps` needs to be set in either top level or interface settings";
        }
      ];
```
