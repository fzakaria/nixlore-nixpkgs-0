From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:27:23 +0000
Message-ID: <543303.rc3674185059@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673297768@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673297768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674185059
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +          wants = [ "network-pre.target" ];
> +          wantedBy = [
> +            "network-pre.target"
> +            "multi-user.target"
> +          ];
> +          reloadIfChanged = true;
> +
> +          unitConfig.ConditionPathIsDirectory = "/sys/fs/bpf";

in theory it's possible but i have a feeling that `bpf` programs are not that simple
maybe i should take a look at `scx` once again
