From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.navbar-card: use finalAttrs, add update script, support aarch64-linux
Date: Fri, 08 May 2026 01:40:01 +0000
Message-ID: <508170.rc3205698084@nixpkgs.nixlore.dev>
In-Reply-To: <508170.patch.3559bcc40a08@nixpkgs.nixlore.dev>
References: <508170@nixpkgs.nixlore.dev> <508170.patch.3559bcc40a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508170#discussion_r3205698084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
> @@ -57,7 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    outputHash = "sha256-F8nNDBl/BYhtwggaZd61oibYE4j5u7WPVjLG8P4UEcc=";
> +    outputHash =
> +      {
> +        "x86_64-linux" = "sha256-F8nNDBl/BYhtwggaZd61oibYE4j5u7WPVjLG8P4UEcc=";
> +        "aarch64-linux" = "sha256-pd9P82wwmoNdDTMa92SmA2KgwnFIbXtoitcGP+QfOyk=";
> +      }
> +      .${stdenv.hostPlatform.system}
> +        or (throw "navbar-card: unsupported platform ${stdenv.hostPlatform.system}");

Does nix-update support updating hashes like that?
