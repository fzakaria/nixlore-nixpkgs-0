From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 08:41:33 +0000
Message-ID: <502310.rc3655605443@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655605443
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap-text-verifier/src/Makefile b/pkgs/by-name/li/libcap-text-verifier/src/Makefile
> @@ -0,0 +1,11 @@
> [...]
> +
> +LDFLAGS = -lcap
> +
> +all: libcap-text-verifier
> +
> +libcap-text-verifier: main.c
> +	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)
> +

Maybe a simple check phase would also make sense, just executing `libcap-text-verifier` on a few capability strings to make sure the thing does work. E.g. just calling on `cap_setuid+ep` which we use for `newuidmap`/`newgidmap` since #510829. Don't forget `doCheck = true;` in the nix package if you do add make checks here.
