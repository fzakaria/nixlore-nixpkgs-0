From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Mon, 17 Aug 2026 12:15:08 +0000
Message-ID: <552737.rc3796237514@nixpkgs.nixlore.dev>
In-Reply-To: <552737.patch.d85d744fe610@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.patch.d85d744fe610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3796237514
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/trailbase/default.nix b/nixos/tests/trailbase/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    machine =
> +      { pkgs, ... }:
> +      {
> +        environment.systemPackages = [
> +          pkgs.curl
> +          (pkgs.writers.writePython3Bin "trailbase-api" {
> +            flakeIgnore = [ "E501" ];
> +          } (builtins.readFile ./api.py))

can the test be simpler? (if you can manage this level complexity feel free to ignore, im not sure if breaking changes will cause a fairly comprehensive test to break or not)
