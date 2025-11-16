From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: disable create-symlinks hook
Date: Sun, 16 Nov 2025 13:59:41 +0000
Message-ID: <461949.rc2531975173@nixpkgs.nixlore.dev>
In-Reply-To: <461949.patch.df483ccf9f70@nixpkgs.nixlore.dev>
References: <461949@nixpkgs.nixlore.dev> <461949.patch.df483ccf9f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461949#discussion_r2531975173
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -232,12 +232,8 @@
> [...]
> -                hostPath = "${lib.getLib nvidia-driver}/etc";
> -                containerPath = "${lib.getLib nvidia-driver}/etc";
> -              }
> -              {
> -                hostPath = "${lib.getLib nvidia-driver}/share";
> -                containerPath = "${lib.getLib nvidia-driver}/share";
> +                hostPath = "${lib.getLib nvidia-driver}";
> +                containerPath = "${lib.getLib nvidia-driver}";

Not a blocker: why did we have the more granular mounts previously, and why do we lump them together now?
