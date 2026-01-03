From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sat, 03 Jan 2026 11:33:19 +0000
Message-ID: <464322.rc2658875615@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2656567565@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2656567565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2658875615
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2208,6 +2221,8 @@ in
>        };
>      };
>  
> +    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";

I'm not sure actually. I chose to enable it for every service because:
* The `pam_umask` manpage didn't make it clear to me that only `login` needs it.
* Other tutorials/answers (e.g. [here](https://stackoverflow.com/a/10221511)) suggest adding the `pam_umask` line to `pam.d/common-session`, which according to [SUSE docs](https://documentation.suse.com/sles/12-SP5/html/SLES-all/cha-pam.html) is `include`d by all services.
