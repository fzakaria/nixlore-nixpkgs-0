From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sun, 16 Aug 2026 11:54:25 +0000
Message-ID: <552662.c5307302025@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5307302025
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you also want to change the representation of the URLs per mirror to a list instead of a space-separated string? Manually constructing the bash `set` representation `mirrorname=([0]="URL" [1]="another_URL")` is a bit annoying - and we'd need to adapt the `fetchurl` `builder.sh` as well.

A downside for me at the moment is that it will funnel the derivation through a builder without `strictDeps`/`structuredAttrs`, but I guess `writeTextFile` needs to be tackled at some point anyway.

EDIT: https://github.com/NixOS/nixpkgs/pull/553372
