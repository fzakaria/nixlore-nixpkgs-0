From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 16:35:52 +0000
Message-ID: <498925.c4106559714@nixpkgs.nixlore.dev>
In-Reply-To: <498925@nixpkgs.nixlore.dev>
References: <498925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498925#issuecomment-4106559714
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > E.g., I've verified this works as a general test case:
> 
> Thanks. I can understand why that fixes the "setting up the build env" part, but not why `printf "%s" "$text" > $out` doesn't fail with `Argument list too long`. Anyway, your test shows it works, I'll approve.

[Supposedly](https://unix.stackexchange.com/a/519838) because the `printf` builtin avoids the `execve(2)` syscall, which is what actually imposes the limit for things like `echo`.
