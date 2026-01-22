From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Thu, 22 Jan 2026 05:33:36 +0000
Message-ID: <481815.rc2715367016@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2706721485@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2706721485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2715367016
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -181,20 +185,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    tests.stalwart = nixosTests.stalwart;
>    };
>  
>    meta = {
> -    description = "Secure & Modern All-in-One Mail Server (IMAP, JMAP, SMTP)";
> -    homepage = "https://github.com/stalwartlabs/mail-server";
> -    changelog = "https://github.com/stalwartlabs/mail-server/blob/main/CHANGELOG.md";
> +    description = "Secure, modern, and all-in-one mail & collaboration server fluent in IMAP, JMAP, SMTP, CalDAV, CardDAV, and WebDAV";

> Doesn't it search `longDescription` too though? I'm fine with this being in `longDescription`.

You would think so, but `meta.longDescription` is ignored in `nix search` queries. Not quite sure where the implementation/code is for `nix search`, but did a small test with `authelia` package.

It has defined both `description` and `longDescription`, yet searching for terms only found in `longDescription` (ie, `(T|t)raefik`) does not return `authelia` in the results.

```
$ nix search nixpkgs traefik
* legacyPackages.aarch64-linux.traefik (3.6.4)
  Modern reverse proxy

* legacyPackages.aarch64-linux.traefik-certs-dumper (2.10.0)
  Dump ACME data from traefik to certificates
```
