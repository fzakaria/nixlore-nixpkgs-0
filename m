From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 as build input
Date: Tue, 30 Sep 2025 18:20:50 +0000
Message-ID: <447485.rc2392463885@nixpkgs.nixlore.dev>
In-Reply-To: <447485.rc2392142643@nixpkgs.nixlore.dev>
References: <447485@nixpkgs.nixlore.dev> <447485.rc2392142643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447485#discussion_r2392463885
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -33,6 +36,8 @@ let
>  
>      vendorHash = "sha256-msv+ZG6uabTtPDVcRksRd8UTSpoztMKw3YGxvhJr26w=";
>  
> +    buildInputs = [ python3 ];

I was actually wondering whether it had to be listed in `buildInputs`. Do you know some documentation that explains the effect of `buildInputs` and when it is required? That's a thing that has been puzzling me for a long time. From what I've read, the `buildInputs` are added to the environment (whatever this means). However, the `python3` binary is not added to path if I add it to the `buildInputs` only.
