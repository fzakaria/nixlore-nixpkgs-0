From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Thu, 05 Nov 2026 00:22:51 +0000
Message-ID: <545397.c6646034371@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6646034371
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Latest version of snowflake-cli](https://github.com/snowflakedb/snowflake-cli/blob/main/pyproject.toml) asks for connector 4.8.1. `snowflake-python-connector` had three major changes since 4.7.1:

- 4.7.3 turns on log secret masking, restricts WIF and changes PrivateLink OCSP URL cache handling.
- OCSP revocation checks are now off by default (security-relevant) in 4.8.0
- 4.8.1 dropped py310 support, but I guess since it has been removed anyway that's not a problem?

[Release notes link](https://docs.snowflake.com/en/release-notes/clients-drivers/python-connector-2026).

I can see two paths forward:

1. Push 4.7.1 through. Rebase, remove aio tests, fix `nixpkgs-review`. Doable, the backport to 26.05 is easier(?). Snowflake CLI will need another PR bumping the connector.
2. Go straight to 4.8.1. Rebase, remove aio tests, bump, fix `nixpkgs-review`. Not sure if the things I highlighted above complicate the backport.
