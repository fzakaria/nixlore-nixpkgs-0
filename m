From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litellm: warn when database mode lacks a prisma client
Date: Sat, 27 Jun 2026 06:29:03 +0000
Message-ID: <533132.c4815640910@nixpkgs.nixlore.dev>
In-Reply-To: <533132@nixpkgs.nixlore.dev>
References: <533132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533132#issuecomment-4815640910
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I override that? We should probably add an example or link a relevant part of the doc.
> 
> Also, why can't we change the package to just generate that? Is that not possible to be done generically?

@SuperSandro2000 The option is `services.litellm.package`, which you can point at a litellm build that has the Prisma client pre-generated against litellm's schema. I have a working implementation here: https://codeberg.org/anish/llm-pkgs#litellm

Generating the client is doable, but AFAIK it means vendoring the whole Prisma toolchain as FODs. The DB feature relies on prisma-client-py, which is unmaintained. litellm is stuck on prisma-client-py 0.15.0, which requires prisma engine 5.17.0, and the generated client only works against engines of that exact commit. nixpkgs doesn't seem to include prisma_engines_5, and even if it did, the latest is 5.22, not 5.17.

In practice that comes out to four engine blobs (query-engine, schema-engine, prisma-fmt, libquery_engine), a pre-seeded prisma npm CLI cache (since its postinstall pulls engines from S3), the litellm_proxy_extras wheel that carries the schema, and `prisma generate` in postFixup.

litellm is prioritizing a full Rust rewrite over migrating away from prisma-client-py, which will probably be finished in around a year, so I'm not sure if it's even worth attempting.
