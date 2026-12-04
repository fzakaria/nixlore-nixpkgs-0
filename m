From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: change default keyType to ec384 (P-384)
Date: Fri, 04 Dec 2026 07:09:17 +0000
Message-ID: <597121.rc4796614125@nixpkgs.nixlore.dev>
In-Reply-To: <597121.patch.49b6d93f68c5@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev> <597121.patch.49b6d93f68c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121#discussion_r4796614125
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -366,6 +366,8 @@
>      - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
>    Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
>  
> +- `security.acme` now has `ec384` as default `keyType` instead of `ec256`. This regenerates all ACME certificates including their keys. This also changes the ACME account.

It might be good to remind people what changing their ACME account means (when they can and can't ignore the warning). Something like this?

```suggestion
- `security.acme` now has `ec384` as default `keyType` instead of `ec256`. This regenerates all ACME certificates including their keys. This also changes the ACME account, so if you have `CAA` DNS records that specify the `accounturi` parameter they must be updated before new certificates will be issued.
```
