From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 10:20:22 +0000
Message-ID: <597441.rc4798476845@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4798476845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -366,6 +366,10 @@
>      - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
>    Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
>  
> +- `security.acme` changed its default `keyType` from `ec256` to `ec384`. This regenerates all ACME certificates including their keys.
> +
> +- `security.acme` now has a seperate opption `security.acme.*.accountKeyType` for the key type used for the ACME account instead of reusing `seurity.acme.*.keyType`. If you modified `security.acme.*.keyType`, please also change `security.acme.*.accountKeyType` to keep using the same ACME account.

```suggestion
- `security.acme` now has a seperate option `security.acme.*.accountKeyType` for the key type used for the ACME account instead of reusing `seurity.acme.*.keyType`. If you modified `security.acme.*.keyType`, please also change `security.acme.*.accountKeyType` to keep using the same ACME account.
```
