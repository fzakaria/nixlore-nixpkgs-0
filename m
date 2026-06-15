From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Mon, 15 Jun 2026 15:09:51 +0000
Message-ID: <528117.c4709367346@nixpkgs.nixlore.dev>
In-Reply-To: <528117@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#issuecomment-4709367346
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a slightly strange workaround.. But hey, it works, so I won't complain. I'm not sure why the original version didn't work -- maybe someone a bit more knowledgeable will come along later to give pointers.

@GraysonTinker Indeed hopefully someone sheds more light on the original cause of the error! But I did want to share some precedent that I found while troubleshooting originally:

https://github.com/NixOS/nixpkgs/blob/81a059ee93478b2f26bc8bcc615f4f51dd9e7f1d/pkgs/by-name/py/pyright/package.nix#L19-L29

Also, I just found the following related documentation, which I didn't at the time:

https://github.com/NixOS/nixpkgs/blob/3604c8c8515856f4459a990b5d57488ddc1a7a5c/doc/languages-frameworks/javascript.section.md#L75-L83

It also shows `jq` package interpolated instead of providing it as `nativeBuildInputs`, so I updated accordingly.

I also updated to use [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) as suggested.
