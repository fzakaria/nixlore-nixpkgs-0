From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: consolidate hardware.nvidiaOptimus into hardware.nvidia
Date: Wed, 23 Sep 2026 19:37:34 +0000
Message-ID: <558870.rc4086514714@nixpkgs.nixlore.dev>
In-Reply-To: <558870.rc4085733403@nixpkgs.nixlore.dev>
References: <558870@nixpkgs.nixlore.dev> <558870.rc4085733403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558870#discussion_r4086514714
X-GitHub-Login: Kiskae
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

The problem is that `cfg.enabled` is implicit. So why not define add `!cfg.disable` to the definition so using this automatically forces off the driver rather than force the user to hunt down the other options.
