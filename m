From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 12:58:51 +0000
Message-ID: <557381.c5540771625@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-5540771625
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised by the fact that there's a diff at all. I guess it's caused by the places wherethe final result of `meta` _is_ forced through something like `meta.mainProgram`, and therefore we just have more attributes in the names? That's acceptable to me - just making sure this doesn't affect us anywhere else.

I'm almost certain the typechecking for meta is whats causing this. Normally nothing should care about the right hand side of the meta attributes unless used in an expression. Since the typechecking probably does some `builtins.typeOf val` that will force the value even if it is never really used.
