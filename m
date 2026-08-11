From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 21:04:21 +0000
Message-ID: <461073.rc3761703722@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3761703722
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,70 @@
> [...]
> +        PrivateDevices = "on";
> +        PrivateUsers = "self";
> +        ProtectKernelTunables = "on";
> +        ProtectControlGroups = "strict";
> +        ProtectProc = "noaccess";
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        MemoryMax = "5M";

Do we know for sure that the service will never go beyond 5MBs? It might be nice with a comment explaining why this is the case, or a reference of some sort.
