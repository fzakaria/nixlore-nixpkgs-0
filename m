From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Darwin stdenvBootstrap fixes 2025-10
Date: Sun, 05 Oct 2025 00:56:00 +0000
Message-ID: <448523.rc2404224587@nixpkgs.nixlore.dev>
In-Reply-To: <448523.patch.54ae3fdcd9b6@nixpkgs.nixlore.dev>
References: <448523@nixpkgs.nixlore.dev> <448523.patch.54ae3fdcd9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448523#discussion_r2404224587
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -22,7 +22,7 @@
>    supportedSystems ? builtins.fromJSON (builtins.readFile ../../ci/supportedSystems.json),
>    # The platform triples for which we build bootstrap tools.
>    bootstrapConfigs ? [
> -    "aarch64-apple-darwin"
> +    "arm64-apple-darwin"

has the triple we use for aarch64 darwin been inconsistent between pkgs vs bootstrap for ages? :c

`aarch64-darwin`'s `pkgs.hostPlatform.config` does give `arm64-apple-darwin`
