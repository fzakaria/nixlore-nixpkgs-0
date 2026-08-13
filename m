From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Thu, 13 Aug 2026 15:55:40 +0000
Message-ID: <520557.rc3776919693@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762433541@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3776919693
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

No clue for the /proc/PID/fd, my goal was to use the Task Storage map to replace the per PID policy with per Tasks policy, to prevent PID reuse, but i could look into this when it's implemented into aya-ebpf. And i think applying a seccomp profile while the project is still in its early stages might cause more troubles than needed. For now stability and compatibility is the priority
