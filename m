From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Wed, 12 Aug 2026 07:58:51 +0000
Message-ID: <520557.rc3764595895@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762433541@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3764595895
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,88 @@
> [...]
> +        RestrictSUIDSGID = true;
> +        LockPersonality = true;
> +        UMask = "0077";
> +        IPAddressDeny = "any";
> +        CapabilityBoundingSet = [
> +          "CAP_SYS_ADMIN"
> +          "CAP_BPF"
> +          "CAP_SYS_PTRACE"

CAP_SYS_PTRACE is used to read /proc/PID/fd (a lsof for GPU) and /proc/PID/environ (to determine if the app should be allowed to use the GPU or not)
