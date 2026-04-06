From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:54:32 +0000
Message-ID: <494870.rc3040563868@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040563868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,256 @@
> [...]
> +              ignoreCacheDirs = lib.mkOption {
> +                type = with lib.types; nullOr bool;
> +                default = null;
> +                description = "Whether to ignore cache directories.";
> +              };
> +              maxFileSize = lib.mkOption {
> +                type = with lib.types; nullOr int;
> +                default = null;

```suggestion
              maxFileSize = lib.mkOption {
                type = with lib.types; nullOr ints.positive;
                default = null;
```
