From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Fri, 24 Jul 2026 07:54:02 +0000
Message-ID: <544831.c5067493727@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5067493727
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of something like this: https://github.com/sophiebsw/nixpkgs/commit/de8f98882abb67d7a545dbae4e467698d4991dac?

It's kinda the inverse of what you described, a wrapper package that either wraps or directly outputs the platform packages (as opposed to two different wrappers of one underlying unwrapped package, as the Darwin and Linux packages seem too different for this). I did expose the unwrapped package as part of the fhsenv derivation and use finalAttrs, which means it's dependent on https://github.com/NixOS/nixpkgs/pull/498806. But given that this is a major change that doesn't need to be backported, I don't mind waiting for that to be merged and aiming for the next release.

I'm not sure if the state it's in is any good, I threw it together quickly and still am new and unsure on best practices when working with nixpkgs. I can confirm it builds and runs on both Linux and Darwin, but I haven't meaningfully tested functionality. Also, if you want, I could preserve the existing approach to the package (i.e. autopatchelf) as an option, given that I added an option to disable fhsenv on Linux but right now that would just cause errors by default.

I would really appreciate if you could give your thoughts on this approach/feedback on my implementation. And if you think it's reasonable, I would be happy to finalize it and follow through on getting it merged once the required PR is landed.
