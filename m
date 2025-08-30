From: "shielded-nate" <shielded-nate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bash
Date: Sat, 30 Aug 2025 13:46:56 +0000
Message-ID: <429953.c3239277207@nixpkgs.nixlore.dev>
In-Reply-To: <429953@nixpkgs.nixlore.dev>
References: <429953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429953#issuecomment-3239277207
X-GitHub-Login: shielded-nate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like it's just translation file changes:
> 
> $ curl --output bash-5.3-old.tar.gz --silent https://ftp.fr.openbsd.org/pub/OpenBSD/distfiles/bash/bash-5.3.tar.gz
> $ nix hash file ./bash-5.3-old.tar.gz
> sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=
> $ curl --output bash-5.3-new.tar.gz --silent https://mirrors.kernel.org/gnu/bash/bash-5.3.tar.gz
> $ nix hash file ./bash-5.3-new.tar.gz 
> sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=
> ```
> $ mkdir bash-5.3-old && tar xf bash-5.3-old.tar.gz -C bash-5.3-old
> $ mkdir bash-5.3-new && tar vf bash-5.3-new.tar.gz -C bash-5.3-new
> $ diff -r bash-5.3-old bash-5.3-new
> Binary files bash-5.3-old/bash-5.3/po/ka.gmo and bash-5.3-new/bash-5.3/po/ka.gmo differ
> Only in bash-5.3-new/bash-5.3/po: stamp-po
> ```

Hi, I've run into this issue. Before I try updating to latest main, I wanted to learn how you discovered the source of `bash-5.3-old.tar.gz` so that next time I see a hash check failure I know how to investigate the change.
