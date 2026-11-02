From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Mon, 02 Nov 2026 15:23:23 +0000
Message-ID: <567454.rc4444183834@nixpkgs.nixlore.dev>
In-Reply-To: <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4444183834
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -114,10 +115,11 @@
> [...]
>            CapabilityBoundingSet = [
> -            "CAP_NET_ADMIN CAP_NET_RAW CAP_SYS_ADMIN CAP_DAC_OVERRIDE CAP_SETUID CAP_SETGID CAP_CHOWN CAP_MKNOD"
> +            "CAP_NET_ADMIN CAP_NET_RAW CAP_SYS_ADMIN CAP_DAC_OVERRIDE CAP_FOWNER CAP_SETUID CAP_SETGID CAP_CHOWN CAP_MKNOD"
>            ];
>            SystemCallFilter = [
> -            "~@aio @chown @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @pkey @privileged @raw-io @reboot @sandbox @setuid @swap @timer"
> +            "~@aio @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @pkey @privileged @raw-io @reboot @sandbox @setuid @swap @timer"
> +            "@chown"

Nit, with apologies for not spotting this first time around: I think we should either specify all elements in a single string, or all elements as separate strings. The split here is confusing.
