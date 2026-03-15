From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Sun, 15 Mar 2026 20:52:49 +0000
Message-ID: <473648.c4063866507@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-4063866507
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is runtime, though. Violators will compile just fine but then fail when reaching a code path which breaks this condition (i.e. accesses beyond). That might be annoying to discover. An example reported just now [in chat](https://matrix.to/#/#staging:nixos.org) is `chromium`.

This is why I built a lot of the nixos tests too (and FWIW I do think I successfully built the chromium one during the development of this). We have no other practical automated way of discovering such breakages, and it's unreasonable to suggest we have to do a full nixpkgs rebuild and test the execution of all build products before making a hardening flags change. This is what staging is _for_.

It's also another reason it's important for us to enable as many unit test suites as possible in packages.
