From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Sat, 18 Apr 2026 01:43:50 +0000
Message-ID: <445715.rc3104239167@nixpkgs.nixlore.dev>
In-Reply-To: <445715.rc3089960018@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.rc3089960018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r3104239167
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -237,22 +245,41 @@ in
> [...]
> +        useACMEHost = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = null;
> +          example = "mumble.example.com";
> +          description = ''
> +            Host of an existing Let's Encrypt certificate to use for TLS.
> +            Make sure that the certificate directory is readable by the
> +            `murmur` user or group. *Note that this option does not

Well, since this is just reusing the infrastructure of `security.acme`, which is mentioned in the part "Note that ...", you will have to get familiar with how this one works. I don't think there's more documentation within the Murmur module needed, because `security.acme` does all of it. This change just hooks up the Murmur module to it.

In case of permissions, I suggest to have a look at `security.acme.certs.<name>.group`.
