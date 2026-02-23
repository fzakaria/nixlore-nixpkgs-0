From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Mon, 23 Feb 2026 14:16:42 +0000
Message-ID: <470709.c3945028161@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3945028161
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like moving `GOFLAGS` into `env` unintentionally made it leak into `goModules` too (which I assume is the problem):

`goModules` already explicitly inherited `env`, which didn't initially contain `GOFLAGS` via `env = finalAttrs.env or { };`.
Would it be necessary and sufficient to filter out only `GOFLAGS`?
