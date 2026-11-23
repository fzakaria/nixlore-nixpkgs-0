From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: don't override entire fixupPhase
Date: Mon, 23 Nov 2026 14:02:31 +0000
Message-ID: <591867.c7103394499@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867#issuecomment-7103394499
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this works, we could avoid overriding buildGoModule's phases and instead exclude the [problematic package](https://github.com/github/gh-stack/tree/v0.3.0/scripts/test).
> 
> https://github.com/NixOS/nixpkgs/blob/61f7df79a79b4f686d22dba9e001aee1ceff860d/doc/languages-frameworks/go.section.md?plain=1#L174
> 
> edit: or the other way around, only include the main cmd
> 
> https://github.com/NixOS/nixpkgs/blob/61f7df79a79b4f686d22dba9e001aee1ceff860d/doc/languages-frameworks/go.section.md?plain=1#L158

Having just tested it, `subPackages` doesn't seem to work at all for this package – it triggers build failures with any combination I've tried – while `excludedPackages` means the test binary doesn't get built at all, and therefore we miss out on the extra checks it currently runs during `checkPhase`.
