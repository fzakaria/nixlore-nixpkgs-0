From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add a `slim` passthru helper
Date: Wed, 25 Mar 2026 11:22:35 +0000
Message-ID: <503326.c4125777244@nixpkgs.nixlore.dev>
In-Reply-To: <503326@nixpkgs.nixlore.dev>
References: <503326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503326#issuecomment-4125777244
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really prefer the solution from #501357

Note that it doesn't have to be one or the other, we could land both, they do not conflict.

That being said, if it had to be one or the other, wouldn't you agree that the solution in this PR is more powerful because it's not restricted to `src`? I agree that any breaking change is annoying to deal with, and maybe I haven't been looking close enough, but to me this one doesn't look it's affecting that many folks. With that helper you could workaround the issue you're having by passing `nodejs.overrideAttrs (old: { inherit (old.passthru.slim) src; })`, and the upside is that if you need that for another attribute, you can do it without needing to make a PR here.
