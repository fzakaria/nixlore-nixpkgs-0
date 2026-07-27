From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 13:18:26 +0000
Message-ID: <502310.rc3657465140@nixpkgs.nixlore.dev>
In-Reply-To: <502310.rc3655592867@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.rc3655592867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657465140
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap-text-verifier/src/Makefile b/pkgs/by-name/li/libcap-text-verifier/src/Makefile
> @@ -0,0 +1,11 @@
> +.PHONY: all install
> +
> +LDFLAGS = -lcap
> +
> +all: libcap-text-verifier
> +
> +libcap-text-verifier: main.c
> +	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

Uh oh, see https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657425651, i should have tested more. All are fine, except `-fsanitize=address` breaks musl, so maybe not that one
