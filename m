From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 22:39:28 +0000
Message-ID: <455362.c3445128651@nixpkgs.nixlore.dev>
In-Reply-To: <455362@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#issuecomment-3445128651
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the very first commit of #271762, which this PR unblocked, fixes the eval issue again and was merged soon after.

> `staging` contains the breaking commit but not yet the fixing one

c4e3b67afb2508d5e174ed2ea3c5e339cfd37e9b adds an earlier `// { override }`, but _keeps_ the problematic one outer `// optionalAttrs (f ? override) { override }` fixed by this PR. I assume that the earlier fixed `// { override }` is giving nix a way to optimize away the strictness, or at least avoid the symptoms _caused_ by the strictness. So it makes sense that c4e3b67afb2508d5e174ed2ea3c5e339cfd37e9b would "resolve" or at least "mask" the issue.

Thanks both for your thorough investigation, analysis, fixes, improvements, etc!

I'll merge this now, as it is an objectively good patch. Even if c4e3b67afb2508d5e174ed2ea3c5e339cfd37e9b means we won't see any changes _in practice_ with modern nix implementations, it's still good to remove unnecessary potential strictness from the code.
