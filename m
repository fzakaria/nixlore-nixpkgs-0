From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Tue, 18 Aug 2026 15:15:31 +0000
Message-ID: <552737.rc3805411814@nixpkgs.nixlore.dev>
In-Reply-To: <552737.rc3796237514@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.rc3796237514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3805411814
X-GitHub-Login: sempiternal-aurora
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

Would it be worth packaging https://pypi.org/project/trailbase/#description? This might help clean it up a decent chunk.
