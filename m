From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Wed, 17 Dec 2025 15:20:39 +0000
Message-ID: <468537.rc2627489732@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2617054843@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2617054843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2627489732
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +let
> +  version = "1.00.39.12_00.15";
> +  supportedArchitectures = {
> +    x86_64-linux = "x86_64";
> +    i686-linux = "i386";
> +  };
> +  unsupportedError = throw "Your architecture ${stdenv.hostPlatform.system} is not supported";
> +  installationPath = lib.attrsets.attrByPath [

Looks much cleaner, thanks! `throw` looks like a function (?) or something, had to keep it assigned in the let-binding. I've took a look at the tree and updated my code to match the existing pattern repeating in the tree.
