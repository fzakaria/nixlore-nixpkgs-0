From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: fix loading plugins in doveadm
Date: Thu, 03 Dec 2026 21:20:48 +0000
Message-ID: <536678.rc4791667007@nixpkgs.nixlore.dev>
In-Reply-To: <536678.rc4730822490@nixpkgs.nixlore.dev>
References: <536678@nixpkgs.nixlore.dev> <536678.rc4730822490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536678#discussion_r4791667007
X-GitHub-Login: fooker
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

Right, it just mimics, what is already there for modules, but makes it available for the `doveadm` command, too.
