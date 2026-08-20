From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 20 Aug 2026 21:23:28 +0000
Message-ID: <552662.c5361844911@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5361844911
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was waiting on feedback on how deep to go with the refactoring before testing. But the new push should be better: the resulting mirror file is the same as the original, modulo sorting and quoting of singleton mirror lists.

Should we have explicit sorting somehow so the mirror file doesn't change after this, or is the conversion from nix attrset -> bash associative array -> looping over that array stable anyway, even if not sorted alphabetically?
