From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Sun, 29 Nov 2026 15:59:07 +0000
Message-ID: <586838.rc4732099602@nixpkgs.nixlore.dev>
In-Reply-To: <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4732099602
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,145 @@
> [...]
>  }:
> +let
> +  chromiumPlatform =
> +    {
> +      "x86_64-linux" = "linux64";
> +      "aarch64-linux" = "linuxarm64";
> +    }
> +    .${stdenvNoCC.hostPlatform.system} or null;

`or null`, so does that really mean any platform is supported and chromium is completely optional? Below you're also checking for `chromiumPlatform != null`, potentially skipping the entire `buildPhase`, so is this expected to work and be usable on platforms that aren't listed here like darwin for example?

(sorry if this is a stupid question, haven't used burpsuite in a while now)
