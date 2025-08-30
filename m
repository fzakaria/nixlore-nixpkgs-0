From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cups-pdf: fix settings type
Date: Sat, 30 Aug 2025 14:29:38 +0000
Message-ID: <438619.c3239304765@nixpkgs.nixlore.dev>
In-Reply-To: <438619@nixpkgs.nixlore.dev>
References: <438619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438619#issuecomment-3239304765
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I don't really understand the freeform system, from looking at [`dfb2f12`/nixos/doc/manual/development/freeform-modules.section.md](https://github.com/NixOS/nixpkgs/blob/dfb2f12e899db4876308eba6d93455ab7da304cd/nixos/doc/manual/development/freeform-modules.section.md) , you're right that there is an `attrsOf` missing here.

Yes, "freeform" types must always be an attrs type (either `attrsOf` or `lazyAttrsOf` should be fine, IIRC). That's because a submodule is itself another module eval, so its resulting `config` must be an attrset.
