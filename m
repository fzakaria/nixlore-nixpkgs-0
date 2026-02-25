From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Wed, 25 Feb 2026 03:23:19 +0000
Message-ID: <493843.c3956490712@nixpkgs.nixlore.dev>
In-Reply-To: <493843@nixpkgs.nixlore.dev>
References: <493843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493843#issuecomment-3956490712
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the issue - the `@out@` variable is substituted inside the `makeSetupHook` derivation, which is a different path from the `$out` from the `qtbase` derivation, which is what we want. 
Testing a possible solution (but it needs to do some large rebuilds - will check in the morning).
