From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 09 Jun 2026 03:35:50 +0000
Message-ID: <517991.rc3377726184@nixpkgs.nixlore.dev>
In-Reply-To: <517991.rc3366676491@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.rc3366676491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3377726184
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
> @@ -0,0 +1,253 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +      };
> +      inherit script;
> +    }
> +    // lib.optionalAttrs useWantedBy {
> +      wantedBy = [ "zfs-import-${pool}.service" ];

Yep!
