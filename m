From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 12:42:25 +0000
Message-ID: <533439.rc3452270605@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452270605
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -75,6 +75,18 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +            // `security.capability` xattr at all (e.g. the `noxattr` tmpfs
> +            // backing `/run/wrappers` inside an unprivileged systemd-nspawn
> +            // test container). A store with no capability support has, by
> +            // definition, no file capabilities to raise -- treat it exactly
> +            // like the ENODATA "none set" case rather than aborting. This is
> +            // unconditionally correct: had the build-time `setcap` succeeded,
> +            // the xattr would be queryable; on a backend where it cannot be
> +            // set it can equally never be read.

This can (and probably should) be condensed.
