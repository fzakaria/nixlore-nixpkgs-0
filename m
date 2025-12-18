From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 01:09:19 +0000
Message-ID: <469437.rc2629140183@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2629140183
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -66,16 +68,17 @@ let
> [...]
>        hash = "sha256-m/JxsKnVhcya7dUz1MBMQKwEdqoV3xQiGOoT4egh3K4=";
>      };
>  
>      strictDeps = true;
>      nativeBuildInputs = [
>        nodejs
> -      pnpm.configHook
> +      (pnpmConfigHook.override { inherit pnpm; })

Can you update also this?
