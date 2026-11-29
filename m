From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: fix loading plugins in doveadm
Date: Sun, 29 Nov 2026 09:27:41 +0000
Message-ID: <536678.rc4730822490@nixpkgs.nixlore.dev>
In-Reply-To: <536678.patch.5ac341e93959@nixpkgs.nixlore.dev>
References: <536678@nixpkgs.nixlore.dev> <536678.patch.5ac341e93959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536678#discussion_r4730822490
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/load-extended-modules.patch b/pkgs/by-name/do/dovecot/load-extended-modules.patch
> @@ -10,3 +10,17 @@ index e0a0a5b..a7fd725 100644
> [...]
> +ib/src/doveadm/doveadm-util.cndex e0a0a5b..a7fd725 100644
> +--- a/src/doveadm/doveadm-util.c
> ++++ b/src/doveadm/doveadm-util.c
> +@@ -19,6 +19,8 @@
> + #include <sys/stat.h>
> + #include <ctype.h>
> +
> ++#define DOVEADM_MODULEDIR "/run/current-system/sw/lib/dovecot/modules/doveadm"

You should refer to the package's own path, by substituting the path in Nix with `replaceVars`.

https://nixos.org/manual/nixpkgs/unstable/#pkgs-replacevars

This pattern is very much wrong. It assumes the package installed is the same version as the package being run, and the user is using NixOS. This might not be true.
