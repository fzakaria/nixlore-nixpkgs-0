From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Wed, 31 Dec 2025 05:30:33 +0000
Message-ID: <472353.rc2654831738@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2654831738
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,159 @@
> [...]
> +            );
> +        in
> +        [
> +          (lib.mkIf (cfg.enableLocalPortCheck) {
> +            assertion = lib.allUnique localTuples;
> +            message = ''
> +              Detected duplicate values of the following `local-host:local-port` tuples:
> +                > ${toString (findDuplicates localTuples)}

Using `toString` on a list will render it as a space-separated string.

You may instead prefer to use something like `concatStringsSep`, `concatMapStrings` or `concatMapStringsSep` to separate with commas or format as a bulletted list.

E.g. it's common to see `concatMapStrings (s: "\n- " + s)` in nixpkgs.
