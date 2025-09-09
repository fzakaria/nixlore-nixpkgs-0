From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 16:01:15 +0000
Message-ID: <441108.c3271354713@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271354713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So how about, taking it a bit further: we have a `mkAlias` function to handle the structured data → alias conversion; if it’s a rename and `config.allowAliases`, it behaves as described above; otherwise, it produces a `throw`.

This will break CI's Eval during the attrpath generation step. During that step, aliases can't be present, otherwise they will break.

That was where I thought we might use a dummy derivation instead. One that will throw\* when its outpath is being evaluated, but one that can return `meta.available = false;`, essentially.

\* `abort` might be better to not be swallowed by the outpaths step.
