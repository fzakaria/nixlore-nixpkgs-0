From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 17:07:37 +0000
Message-ID: <539798.rc3553446630@nixpkgs.nixlore.dev>
In-Reply-To: <539798.rc3552019698@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev> <539798.rc3552019698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#discussion_r3553446630
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -95,7 +95,6 @@ let
>    arch = stdenv.hostPlatform.linuxArch;
>  
>    dotnet-sdk = if withMono then dotnetCorePackages.sdk_8_0-source else null;
> -  dotnet-sdk_alt = if withMono then dotnetCorePackages.sdk_9_0-source else null;

Isn't it a Godot responsibility to work properly with different .NET versions and the responsibility of the mainteners of other .NET SDK packages to make them work correctly? And if you want to test with other .NET versions, why specifically 9.0? Why not 10.0? Why not any other version? And what about custom .NET SDK packages, that are not in the official repos? Godot is supposed to work with any. NET SDK above 8.0. Should we test all the existing versions?
