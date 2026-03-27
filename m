From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_18: missing oauth2 support
Date: Fri, 27 Mar 2026 20:33:37 +0000
Message-ID: <504158.c4145096438@nixpkgs.nixlore.dev>
In-Reply-To: <504158@nixpkgs.nixlore.dev>
References: <504158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504158#issuecomment-4145096438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the intent of the following line was to enable oauth:

https://github.com/NixOS/nixpkgs/blob/e8004f2b2ed6ef1e8c9252996f5ebf4c2b9fe120/pkgs/servers/sql/postgresql/generic.nix#L356

The default is set to true for v18:

https://github.com/NixOS/nixpkgs/blob/e8004f2b2ed6ef1e8c9252996f5ebf4c2b9fe120/pkgs/servers/sql/postgresql/generic.nix#L62-L70

Also, the lib output has `lib/libpq-oauth-18.so` in it.

I assume what happens is that `libpq` is looking for that file in a different folder.
