From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Thu, 25 Jun 2026 19:40:53 +0000
Message-ID: <530537.rc3477176801@nixpkgs.nixlore.dev>
In-Reply-To: <530537.rc3476131211@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev> <530537.rc3476131211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#discussion_r3477176801
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -30,6 +30,9 @@
> 
> +- The `mumble` and `murmur` packages no longer read the `config.mumble.jackSupport`, `config.mumble.speechdSupport` and `config.murmur.iceSupport` Nixpkgs configuration options.
> +  Configure these feature flags through `.override` instead, for example `mumble.override { jackSupport = true; }` or `murmur.override { iceSupport = false; }`.

I'm not sure OTTOMH where/how we usually deprecate `config` features, but it does feel like there should be a `config ? mumble -> throw "deprecation message"` assertion somewhere.
