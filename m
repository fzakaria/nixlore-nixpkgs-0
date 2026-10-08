From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Thu, 08 Oct 2026 23:55:55 +0000
Message-ID: <566996.c6071387470@nixpkgs.nixlore.dev>
In-Reply-To: <566996@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#issuecomment-6071387470
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks okay, but the problem is that you cannot register the application. I've tried to do so using a valid license and it's not working. CrossOver licenses are written in $CX_ROOT/etc which is in the read-only store. A possible way of doing this would be (created with the help of AI) that worked for me:

**pkgs/by-name/cr/crossover/launcher.sh** (new file)
```
#!@shell@
set -eu

# Writable per-user root; CrossOver's equivalent of Wine's WINEPREFIX.
: "${CX_DEVELOP_ROOT:=${XDG_DATA_HOME:-$HOME/.local/share}/crossover}"
export CX_DEVELOP_ROOT

# Setting CX_DEVELOP_ROOT makes CrossOver skip its own sys.path setup.
PYTHONPATH="@out@/lib/python${PYTHONPATH:+:$PYTHONPATH}"
export PYTHONPATH

# Link the read-only install in, but keep etc/ writable for the licence/config.
mkdir -p "$CX_DEVELOP_ROOT/etc"
for entry in @out@/*; do
  name=${entry##*/}
  if [ "$name" = etc ]; then
    continue
  fi
  if [ -L "$CX_DEVELOP_ROOT/$name" ] || [ ! -e "$CX_DEVELOP_ROOT/$name" ]; then
    ln -sfn "$entry" "$CX_DEVELOP_ROOT/$name"
  fi
done

exec "@out@/bin/.@prog@-unwrapped" "$@"
```

**pkgs/by-name/cr/crossover/package.nix** — append inside the linux derivation's postFixup
```
      # CrossOver writes its licence and config to $CX_ROOT/etc, but $CX_ROOT is
      # the read-only store. Wrap the entry points to redirect it to a writable
      # per-user root (see launcher.sh).
      for prog in crossover cxregister; do
        mv "$out/bin/$prog" "$out/bin/.$prog-unwrapped"
        substitute ${./launcher.sh} "$out/bin/$prog" \
          --replace-fail '@shell@' "${stdenv.shell}" \
          --replace-fail '@out@' "$out" \
          --replace-fail '@prog@' "$prog"
        chmod +x "$out/bin/$prog"
      done
```
