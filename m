From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Mon, 13 Oct 2025 12:57:28 +0000
Message-ID: <445774.c3397428028@nixpkgs.nixlore.dev>
In-Reply-To: <445774@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774#issuecomment-3397428028
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always thought `name` was a mistake, and it would have been better to handle this in the type declaration: `attrsWith { elem = name: submodule { config._module.args.name = name; }; }`, so I'm not so sure that we should repeat the same pattern here. The implementation looks painful and it seems this will have a runtime cost that applies to all lists.
Not to mention that lists don't support other things like import order invariance or element overriding.
