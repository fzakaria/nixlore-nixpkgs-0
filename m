From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 15:17:04 +0000
Message-ID: <426828.c3109077638@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109077638
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see one problem with that, kinda, for my use case: as far as i understand it, niri plans to make some breaking changes with KDL v2 (since the syntax is already distinct), and preserve the old config structure if you pass it a KDL v1 document. https://github.com/YaLTeR/niri/discussions/1142

So, it would perhaps be nice to encode the KDL version in the type somehow (maybe as part of the document definition?).

But, that's not the "normal" case: KDL v1 and v2 are supposed to be forwards-and-backwards-compatible with lossless conversion. Encoding the KDL version before the "writers" step does feel like it's basically ignoring the philosophy of KDL.

Perhaps it would be better for specifically niri to have a `kdl-version` option (next to `config`), because it plans to behave "weirdly", and e.g. a very simple document which is valid in both (like `spawn-at-startup "hello"` with no other config) could potentially change meaning in niri after the v2 switch. Compare to `services.caddy.adapter` (which also represents a "config version" or a format or something)

It's also important to stress that i am trying to accommodate a hypothetical future version of a software that does not exist yet and is subject to change. Take this comment with a grain of salt
