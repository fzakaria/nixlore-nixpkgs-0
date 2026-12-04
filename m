From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 16:45:27 +0000
Message-ID: <597441.rc4802817103@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4802817103
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -366,6 +366,12 @@
>      - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
>    Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
>  
> +- `security.acme` now has a separate option `security.acme.*.accountKeyType` for the key type used for the ACME account instead of reusing `seurity.acme.*.keyType`. If you modified `security.acme.*.keyType`, please also change `security.acme.*.accountKeyType` to keep using the same ACME account.
> +  Users who configured a CAA record on their domain with an explicit `accountUri` are only affected, when they previously set `security.acme.*.keyType` to a custom value. You can either change the CAA record or set `security.acme.*.accountKeyType` to the value you set `security.acme.*.keyType` to previously.
> +
> +- `security.acme` changed its default `keyType` from `ec256` to `ec384`. This regenerates all ACME certificates including their keys. The account key still uses `ed256` for now, this can be modified using `security.acme.*.accountKeyType`.
> +  This change affects users who configured DANE.

```suggestion
- The default value `security.acme.*.keyType` has changed from `ec256` to `ec384`. This regenerates all ACME certificates and their associated keys. The account key retains the `ec256` default.
  If you use DANE, update your TLSA records to match the newly generated certificates.
```
