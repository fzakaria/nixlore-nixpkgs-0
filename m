From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.14.0 -> 0.16.0
Date: Wed, 26 Aug 2026 16:34:18 +0000
Message-ID: <495112.rc3864754619@nixpkgs.nixlore.dev>
In-Reply-To: <495112.rc3863914735@nixpkgs.nixlore.dev>
References: <495112@nixpkgs.nixlore.dev> <495112.rc3863914735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495112#discussion_r3864754619
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kaidan/default.nix b/nixos/tests/kaidan/default.nix
> @@ -129,19 +124,21 @@
> [...]
>        # and just take a screenshot.
>        # TODO: verify messages exist in the screenshot.
>        with subtest("Chat between 2 users"):
>          # add alice to john's contacts with an initial message
> -        add_contact("alice", users["john"]["message"])
> -        machine.sleep(5)
> +        add_contact("alice")
> +        machine.sleep(20)

> Is it possible to do this reducing the number of sleep calls?

This wait is especially important since adding the contact may take a bit of time. I think `20` is quite reasonable, but I've reduced it to `10`, which also seems to work.
