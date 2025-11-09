From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadow: Patch comments and tests
Date: Sun, 09 Nov 2025 18:17:51 +0000
Message-ID: <458284.rc2508234762@nixpkgs.nixlore.dev>
In-Reply-To: <458284.patch.8afb0778bb8f@nixpkgs.nixlore.dev>
References: <458284@nixpkgs.nixlore.dev> <458284.patch.8afb0778bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458284#discussion_r2508234762
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/fix-install-with-tcb.patch b/pkgs/by-name/sh/shadow/fix-install-with-tcb.patch
> @@ -1,28 +1,12 @@
> [...]
>  -		chown root:shadow $(DESTDIR)$(ubindir)/$$i; \
> --		chmod $(sgidperms) $(DESTDIR)$(ubindir)/$$i; \
> --	done
> --endif
> - if ENABLE_SUBIDS
> - if FCAPS
> - 	setcap cap_setuid+ep $(DESTDIR)$(ubindir)/newuidmap
> + 		chmod $(sgidperms) $(DESTDIR)$(ubindir)/$$i; \

Why do we need to set sgid bits here? The nix daemon does not really support this, and our nix store is mounted `nosuid` by default anyways. Is there a good reason to touch this patch at all? I am willing to hear it, but it is not obvious to me.
