From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: fix find expression in preInstall, move libdenort.so to its own output
Date: Mon, 17 Aug 2026 10:33:00 +0000
Message-ID: <548804.c5314911596@nixpkgs.nixlore.dev>
In-Reply-To: <548804@nixpkgs.nixlore.dev>
References: <548804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548804#issuecomment-5314911596
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are no `deno compile` and `deno desktop` usage in nixpkgs yet, if we need, we can add `setup-hook` like this:
```nix
  # Install setup hooks on the denort and libdenort outputs so consumers get
  # DENORT_BIN and DENORT_DESKTOP_BIN, which `deno compile` and `deno desktop`
  # check before downloading prebuilt binaries from dl.deno.land. The latter
  # is an undocumented dev hook.
  # https://docs.deno.com/runtime/reference/cli/compile/#the-denort-binary
  postFixup = ''
    mkdir -p "$denort/nix-support" "$libdenort/nix-support"
    cat > "$denort/nix-support/setup-hook" <<EOF
    export DENORT_BIN="$denort/bin/denort"
    EOF
    cat > "$libdenort/nix-support/setup-hook" <<EOF
    export DENORT_DESKTOP_BIN="$libdenort/lib/libdenort${stdenv.hostPlatform.extensions.sharedLibrary}"
    EOF
  '';
```
