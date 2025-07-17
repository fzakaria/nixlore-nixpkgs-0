From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 23:30:28 +0000
Message-ID: <426211.c3085828422@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085828422
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I mean what would it do? Create an environment variable called `env`?

Pretty much. `env` was introduced with an overabundance of caution. In the limit, taking any name out of an open attrset and repurposing it is a breaking change. Unfortunately the `mkDerivation` argument is both a dict and a record as in https://nix.dev/manual/nix/2.28/development/json-guideline#extensibility. That should have never happened, but otoh environment variables have aspects of both too, so all software is screwed :D (EDIT: unix software, I mean. Hot take, I know)
