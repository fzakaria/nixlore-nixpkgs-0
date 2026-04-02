From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmd-server
Date: Thu, 02 Apr 2026 19:13:24 +0000
Message-ID: <505992.c4179947609@nixpkgs.nixlore.dev>
In-Reply-To: <505992@nixpkgs.nixlore.dev>
References: <505992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505992#issuecomment-4179947609
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@MiniHarinn](https://github.com/MiniHarinn) the update has already been merged in nixpkgs, see [#502650](https://github.com/NixOS/nixpkgs/pull/502650).
>
> [@j0hax](https://github.com/j0hax) I cannot reproduce this issue locally:
>
> $ cd nixpkgs
> $ git co 1a5741a079d9214ded7e3b4cac5ecc9a13edf4a4
> $ nix run .#fmd-server version
> 1.14.1
> $
>
> Furthermore, I actually run `fmd-server` in production without any issue.

I was able to reproduce the issue on master.

Interestingly, switching to commit 1a5741a079d9214ded7e3b4cac5ecc9a13edf4a4 after building successfully once like you did and building it worked initially, but after performing a system garbage collection it failed again. Not sure what causes this.

https://github.com/user-attachments/assets/64ef9539-0cbc-4e77-81aa-923a47e4ca04

This should now be fully fixed in #506090.
