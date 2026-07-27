From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 08:39:23 +0000
Message-ID: <502310.rc3655592867@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.3fd778eb43a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655592867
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

Maybe we should enforce `-fsanitize=address -Werror` here. There is no upstream CI to check those things. I expect this to be low maintenance, with or without the flags, but C and libcap both can change, I'd rather flag errors early. Especially considering this will run on basically any user machine due to wrappers not being substituted in most cases (people can have the arbitrary permutations of wrappers in use). If we can't control the execution environment, we'd better test all we can test.
