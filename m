From: "roock" <roock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_18: missing oauth2 support
Date: Mon, 27 Jul 2026 09:01:33 +0000
Message-ID: <504158.c5089356055@nixpkgs.nixlore.dev>
In-Reply-To: <504158@nixpkgs.nixlore.dev>
References: <504158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504158#issuecomment-5089356055
X-GitHub-Login: roock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Theoretically I could try to share an example config with postgresql and an oauth2 (OIDC) server, but the main issue is, that in order to successfully use oauth2 on a postgresql server, the server requires a 3rd party library for verifying the oauth2 tokens.

From: https://www.postgresql.org/docs/current/oauth-validators.html
> PostgreSQL provides infrastructure for creating custom modules to perform server-side validation of OAuth bearer tokens. Because OAuth implementations vary so wildly, and bearer token validation is heavily dependent on the issuing party, the server cannot check the token itself; validator modules provide the integration layer between the server and the OAuth provider in use. 

There's an example library implementation from percona that could be used (I already tested this library on a Debian postgresql server): https://github.com/percona/pg_oidc_validator
