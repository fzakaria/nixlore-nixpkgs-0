From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:21:18 +0000
Message-ID: <520557.rc3762433541@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762433541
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

This one is also not quite clear. I see in the upstream docs that the software is doing some syscall tracing through eBPF tracepoints but I didn't think that required this cap. I see the upstream declares this in their units though, probably shouldn't remove it, just curious. Just mark as resolved if you're unsure.
