From: "owobred" <owobred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x32edit: fails to launch
Date: Sun, 25 Oct 2026 12:28:06 +0000
Message-ID: <578570.c6397634388@nixpkgs.nixlore.dev>
In-Reply-To: <578570@nixpkgs.nixlore.dev>
References: <578570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578570#issuecomment-6397634388
X-GitHub-Login: owobred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like running it with `sudo` makes it work (and every subsequent invocation then also works without `sudo`).

```bash
$ sudo ls /lib
ls: cannot access '/lib': No such file or directory

$ x32-edit
bwrap: Can't create file /lib: Permission denied

$ sudo x32-edit
[ launches fine ]

$ sudo ls /lib
[ no output, but not an error, just empty ]

$ x32-edit
[ launches fine now /lib exists ]

$ sudo rm -rdf /lib
[ remove ]

$ x32-edit
bwrap: Can't create file /lib: Permission denied
```

Seemingly, `x32edit` requires `/lib` to exist to work. (which does fix my problem, but probably isn't how the package is meant to work? not really sure what the "nixpkgs approved" approach is here)

I also recorder a video showing it failing to work, but I haven't included it because it lead me to realizing what's shown in the codeblock above.
