From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 01:45:11 +0000
Message-ID: <496325.rc3295722599@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3295722599
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,417 @@
> [...]
> +                    type = types.attrsOf (
> +                      types.submodule {
> +                        freeformType = settingsFormat.type;
> +                        options = {
> +                          url = urlOption;
> +                          labels = labelsOption;
> +                          token_url = mkOption {
> +                            type = types.either types.str types.path;

```suggestion
                            type = types.pathWith {
                              inStore = false;
                            };
```

That's sufficient to allow strings too, but prevents accidentally leaking tokens into the nix store.
