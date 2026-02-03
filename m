From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik-outposts: 2025.10.1 -> 2025.12.3
Date: Tue, 03 Feb 2026 14:27:46 +0000
Message-ID: <485210.c3841661431@nixpkgs.nixlore.dev>
In-Reply-To: <485210@nixpkgs.nixlore.dev>
References: <485210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485210#issuecomment-3841661431
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `v2025.12.3` with the bundled API client versions leads to the same error with the embedded outpost, as in `v2025.12.2`.
The bundled/locked versions are too old and don't match the current schema. Here is a more detailed explanation: https://github.com/goauthentik/authentik/issues/19878#issuecomment-3836884640

We need to build the API clients from the current `schema.yml` and patch them into the build process.

This is my solution for this: 

https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:nixpkgs:authentik-update

I can create a PR if desired.
