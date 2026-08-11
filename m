From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:40:03 +0000
Message-ID: <511659.rc3757209383@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757209383
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +          freeformType = format.type;
> +
> +          options = {
> +            bind = lib.mkOption {
> +              type = lib.types.str;
> +              default = "127.0.0.1 ::1";
> +              description = "The address to bind to.";
> +            };

```suggestion
            bind = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [
                "127.0.0.1"
                "::1"
              ];
              description = "The addresses to bind to.";
            };
```
