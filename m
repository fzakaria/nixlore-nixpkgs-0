From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 12:27:00 +0000
Message-ID: <533439.rc3452164861@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452164861
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -200,6 +200,15 @@ in
>            ${lib.getExe cfg.package} -u
>            chgrp resolvconf ${lib.escapeShellArgs cfg.subscriberFiles}
>            chmod g=u ${lib.escapeShellArgs cfg.subscriberFiles}
> +        ''
> +        # Inside a systemd-nspawn test container the tmpfs backing `/run` is
> +        # effectively `noacl`, so `setfacl` fails with ENOTSUP and activation
> +        # exits 4/NOPERMISSION. The ACL only grants the `resolvconf` group write
> +        # access to `/run/resolvconf`; skipping it in-test costs multi-user

I find the wording of this comment a bit hard to understand (especially the "costs multi-user resolvconf fidelity but not activation correctness" part). 

Can we reformulate it for more clarity?

I think the last sentence is not needed.
