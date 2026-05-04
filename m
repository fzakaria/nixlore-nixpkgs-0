From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Mon, 04 May 2026 16:01:20 +0000
Message-ID: <497098.rc3182816806@nixpkgs.nixlore.dev>
In-Reply-To: <497098.rc3180273047@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev> <497098.rc3180273047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#discussion_r3182816806
X-GitHub-Login: JamieMagee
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

Switched both nodes to `imports`.
