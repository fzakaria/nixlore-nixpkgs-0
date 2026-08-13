From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Thu, 13 Aug 2026 04:21:22 +0000
Message-ID: <520557.rc3772387760@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3762433541@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3762433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3772387760
X-GitHub-Login: h7x4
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

That's interesting, I had no idea those things were guarded on that cap.

I also found https://github.com/OpenGamingCollective/cardwire/issues/157, I guess that would get rid of the need to use `/proc/PID/fd` to track which processes are using the GPU? [Readonly access to `environ` may be available through `CAP_PERFMON`](https://docs.kernel.org/filesystems/proc.html#process-specific-subdirectories).

Could consider adding `ptrace` and friends to the seccomp filter, but it might be more noise than it's worth.
