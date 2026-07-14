From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Tue, 14 Jul 2026 01:00:36 +0000
Message-ID: <541081.c4964364095@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4964364095
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, now I understand what you mean 

I also was considering alternatives with a dynamic blocklist (respecting https://github.com/NixOS/nixpkgs/blob/master/lib/minfeatures.nix), but it would not be doable architecturally since the interpreter doesn't carry historical metadata about at which verion were each `builtins` introduced

Until this is fixed, we can't do anything except an allowlist 

So I will instead just address the maintainability concern of constantly forgetting to re-export them (#369215) by having to acknowledge the exclusion of each excluded `builtins` in a check comparing `builtins` against `lib` plus a static list of explicitly excluded builtins

At least this way if a new builtin is introduced, checks will fail and will prompt us to either polyfill, allowlist, or explicitly blocklist it
