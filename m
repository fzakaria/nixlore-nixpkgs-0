From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 03:38:32 +0000
Message-ID: <557896.r5108388700@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#pullrequestreview-5108388700
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lldb` is broken on Linux it seems, I get:

```
lldb: error while loading shared libraries: libpython3.14.so.1.0:
cannot open shared object file: No such file or directory
```

when I do:

```
nix-shell -I nixpkgs=. -p swift --run 'lldb --version'
```

or

```
nix-shell -I nixpkgs=. -p swift --run '
    printf "print(6 * 7)\n:quit\n" | swift repl
  '
```
