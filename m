From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl5Packages.buildPerlPackage: enable strictDeps and structuredAttrs by default
Date: Mon, 26 Oct 2026 19:28:59 +0000
Message-ID: <577260.c6425372203@nixpkgs.nixlore.dev>
In-Reply-To: <577260@nixpkgs.nixlore.dev>
References: <577260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577260#issuecomment-6425372203
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-testing on staging, but on master everything that is buildable for me (excludes broken and unfree packages, plus `perl5Packages.MacPasteboard` and `perl5Packages.MacSysProfile` because I don't have access to a Darwin system) has identical CA hashes after enabling `strictDeps` and `structuredAttrs`, on an individual basis.

I have added warnings for redundant `strictDeps` and `structuredAttrs` in this PR because it aligns with https://github.com/NixOS/nixpkgs/pull/564651, but I think the Perl packageset has a lot less churn than Python/Rust/Go (and well-intentioned but cargo-culted new addition of these atrributes), so maybe the tradeoff in extra code / extra eval is not worth it in this case.

This PR should probably be held back since it's technically a breaking change and we're in that stage of 26.11 where it's not allowed.
