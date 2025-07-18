From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 10:58:16 +0000
Message-ID: <425977.c3089073462@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089073462
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, added linebreak after LD_LIBRARY_PATH= and forgot to prepend `export` afterwards. 

Either 

```
#!/usr/bin/env bash
dir="$(dirname "$0")"
export LD_LIBRARY_PATH="$(readlink -f "$dir")"
"$dir"/ld-linux-x86-64.so.2 "$dir"/tor -f "$dir"/../torrc.txt
```

or 

```
#!/usr/bin/env bash
dir="$(dirname "$0")"
LD_LIBRARY_PATH="$(readlink -f "$dir")" "$dir"/ld-linux-x86-64.so.2 "$dir"/tor -f "$dir"/../torrc.txt
```

Please don't put "." as a path into environment variables if you can avoid it, it rarely ends well (although not the immediate issue here), and assuming in the cd that you run the script from exactly one level up seems to be a bit of a footgun waiting to fire.
