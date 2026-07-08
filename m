From: "gabrielsoldani" <gabrielsoldani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: don't strip upstream binaries on darwin
Date: Wed, 08 Jul 2026 21:50:42 +0000
Message-ID: <528893.c4919528103@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893#issuecomment-4919528103
X-GitHub-Login: gabrielsoldani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter 
> The strip hook allows to exclude some files from stripping via stripExclude = [ "*.ico" ];. I'd like to make it the https://github.com/NixOS/nixpkgs/pull/539458 on darwin but it's staging material; in the meantime you should be able to set it for just this derivation. WDYT?

I think that's reasonable. 

Regardless of the `*.ico` bug, I think it's weird that we were stripping these binaries in the first place. Especially on Darwin where they may be notarized. Is this even compatible with an unfree license?

I'm OK with either approach, but would prefer if we avoided modifying binaries from unfree binary packages.
