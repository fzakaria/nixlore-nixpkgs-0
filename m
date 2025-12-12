From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Fri, 12 Dec 2025 13:48:50 +0000
Message-ID: <470137.rc2614275543@nixpkgs.nixlore.dev>
In-Reply-To: <470137.patch.96d5cca107d9@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev> <470137.patch.96d5cca107d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#discussion_r2614275543
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
> @@ -0,0 +1,105 @@
> [...]
> +    {
> +      networking.useDHCP = false;
> +
> +      networking.interfaces = lib.mkForce { };
> +
> +      environment.systemPackages = [
> +        (pkgs.writeShellScriptBin "util-linux-test" ''
> +          source ${util-linux-with-check.inputDerivation}

Didn't expect it to be this disgusting, I would prefer your previous approach tbh
