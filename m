From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Sat, 15 Aug 2026 22:51:19 +0000
Message-ID: <461073.rc3790440661@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc3761703722@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc3761703722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3790440661
X-GitHub-Login: usovalx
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

I've been running it this way for quite a while, plus I looked through the code myself - it's very straightforward service, which only every handles 1 packet at a time - so memory usage is very constrained.
