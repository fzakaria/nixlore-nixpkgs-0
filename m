From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 14 Dec 2025 12:56:41 +0000
Message-ID: <468537.rc2617054843@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2617054843
X-GitHub-Login: Yarny0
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

Suggestion: `installationPath = supportedArchitectures.${stdenv.hostPlatform.system} or throw "...";`
