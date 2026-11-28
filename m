From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamvr-linux-fixes: 0.1.4 -> 0.2.1
Date: Sat, 28 Nov 2026 01:17:45 +0000
Message-ID: <590353.rc4724826542@nixpkgs.nixlore.dev>
In-Reply-To: <590353.patch.c55a2db36ff8@nixpkgs.nixlore.dev>
References: <590353@nixpkgs.nixlore.dev> <590353.patch.c55a2db36ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590353#discussion_r4724826542
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -29,27 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>      vulkan-loader
>    ];
>  
> -  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";

@iedame this here is my biggest concern so far - without these two flags, the Vulkan layer refuses to load on my end. In the [official changelog](https://github.com/BnuuySolutions/SteamVRLinuxFixes/releases/tag/v0.2.1), "Potentially fix an issue with executable stack being enabled when built on some distros" is listed, therefore I assume "Noexecstack" is needed?

In your testing, did you manage to get the later to load & log without those flags?
