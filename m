From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: consolidate hardware.nvidiaOptimus into hardware.nvidia
Date: Wed, 23 Sep 2026 19:12:03 +0000
Message-ID: <558870.rc4086274182@nixpkgs.nixlore.dev>
In-Reply-To: <558870.rc4085733403@nixpkgs.nixlore.dev>
References: <558870@nixpkgs.nixlore.dev> <558870.rc4085733403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558870#discussion_r4086274182
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -407,6 +418,10 @@ in
>          # Common
>          {
>            assertions = [
> +            {
> +              assertion = cfg.disable -> !cfg.enabled;

hello i'm not sure if I understand you correctly but `mkEnableOption` by default sets itself to `false`, so we shouldn't have any issues.
