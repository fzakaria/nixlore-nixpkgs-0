From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bash
Date: Thu, 31 Jul 2025 22:36:03 +0000
Message-ID: <429953.c3141545579@nixpkgs.nixlore.dev>
In-Reply-To: <429953@nixpkgs.nixlore.dev>
References: <429953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429953#issuecomment-3141545579
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's just translation file changes:

```shell
$ curl --output bash-5.3-old.tar.gz --silent https://ftp.fr.openbsd.org/pub/OpenBSD/distfiles/bash/bash-5.3.tar.gz
$ nix hash file ./bash-5.3-old.tar.gz
sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=
$ curl --output bash-5.3-new.tar.gz --silent https://mirrors.kernel.org/gnu/bash/bash-5.3.tar.gz
$ nix hash file ./bash-5.3-new.tar.gz 
sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=
```

```text
$ mkdir bash-5.3-old && tar xf bash-5.3-old.tar.gz -C bash-5.3-old
$ mkdir bash-5.3-new && tar vf bash-5.3-new.tar.gz -C bash-5.3-new
$ diff -r bash-5.3-old bash-5.3-new
Binary files bash-5.3-old/bash-5.3/po/ka.gmo and bash-5.3-new/bash-5.3/po/ka.gmo differ
Only in bash-5.3-new/bash-5.3/po: stamp-po
```
