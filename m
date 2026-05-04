From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Mon, 04 May 2026 08:31:06 +0000
Message-ID: <497098.rc3180273047@nixpkgs.nixlore.dev>
In-Reply-To: <497098.patch.ab076fc22ddb@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev> <497098.patch.ab076fc22ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#discussion_r3180273047
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
> @@ -21,7 +21,14 @@ in
>      maintainers = [ ];
>    };
>  
> -  nodes.machine1 = { pkgs, lib, ... }: commonConfig;
> +  nodes.machine1 =
> +    { pkgs, lib, ... }:
> +    lib.recursiveUpdate commonConfig {

Instead of `recursiveUpdate`, you can just set `imports = [ commonConfig ];`. I know the test already uses recursiveUpdate but that's an anti-pattern in NixOS.
