From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 07 Apr 2026 23:17:24 +0000
Message-ID: <495731.rc3048359729@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3048359729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +          schedule = mkOption {
> +            type = nullOr int;
> +            default = null;
> +            description = "Schedule to run every x minutes. If not set it will only run once then exit.";
> +          };
> +
> +          startupDelay = mkOption {
> +            type = int;

```suggestion
            type = nullOr ints.positive;
            default = null;
            description = "Schedule to run every x minutes. If not set it will only run once then exit.";
          };

          startupDelay = mkOption {
            type = ints.positive;
```
