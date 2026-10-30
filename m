From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Fri, 30 Oct 2026 22:26:32 +0000
Message-ID: <571336.c6534809376@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6534809376
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `mold -run` fails to find `mold-wrapper.so` and breaks `evcxr`:

```
$ nix-shell -p evcxr rustc
$$ echo '1+2' | evcxr
Welcome to evcxr. For help, type :help
Error: Compilation failed, but no parsable errors were found. STDERR:
mold: fatal: mold-wrapper.so is missing
```

Smaller reproducer is direct `mold -run` run:

```
$ nix run -f. mold-unwrapped -- -run ls
mold: fatal: mold-wrapper.so is missing
```
