From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 22:29:57 +0000
Message-ID: <461073.rc3762195940@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3762195940
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,70 @@
> [...]
> +      ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "notify";
> +        Restart = "always";
> +        ExecStart = "${cfg.package}/bin/udp514-journal";
> +        DynamicUser = "on";
> +        ProtectSystem = "strict";

There's probably more strict hardening that can be done here. Chroot comes to mind, it's not going to write any files anyway. But it's probably easier to be sure that any additional options doesn't break anything with a more thorough nixos test.
