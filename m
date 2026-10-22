From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 19:50:42 +0000
Message-ID: <458071.c6349859568@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6349859568
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's not obvious to me where the race is, wouldn't `preFixup` always be after `postInstall` has completed?

OK so I think I now understand: `<($out/sbin/bcachefs completions bash)` will hold until `bcachefs` closes its `stdout`, but the bcachefs process may still be running in the background - and even the bash process will terminate with the `bcachefs`  still running in the background.

Understanding that @siraben's patch seems like a convincing fix - though TBH I was surprised phases can leak into each other like this. Bash's `wait` can wait for all child processes to terminate before continuing - perhaps phases and hooks should call that by default? Of course https://xkcd.com/1172/ so we'd need a way for phases to disable that, but it'd seem much more controlled to me.
