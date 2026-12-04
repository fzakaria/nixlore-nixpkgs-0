From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sosedoff pgweb API routes.go RunQuery missing authentication
Date: Fri, 04 Dec 2026 18:29:40 +0000
Message-ID: <596273.c7420492435@nixpkgs.nixlore.dev>
In-Reply-To: <596273@nixpkgs.nixlore.dev>
References: <596273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596273#issuecomment-7420492435
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working as designed, not a vulnerability in the package.

- pgweb is an SQL client; `/api/query` running arbitrary SQL is its purpose.
- HTTP auth is opt-in (`--auth-user` / `--auth-pass`), and the standalone binary binds to `localhost` by default.
- The PoC requires a deployment deliberately exposed on a non-loopback address with no auth, connected as a PostgreSQL superuser. The command execution is PostgreSQL's own `COPY ... TO PROGRAM`, not a pgweb bug.
- No upstream fix or acknowledgement exists (latest release is still v0.17.0), and nixpkgs ships no NixOS service that exposes pgweb.

Closing as not planned.
