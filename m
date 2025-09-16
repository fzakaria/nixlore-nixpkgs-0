From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Tue, 16 Sep 2025 12:00:47 +0000
Message-ID: <442479.c3298251519@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3298251519
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But then the problem happens in callers that bypass this builder and invoke cmake $cmakeFlags unquoted (some external packages do this, like I saw it in pkgs/top-level/emscripten-packages.nix): raw ; in list-valued -D…= splits the shell command.

Ah! I don't think[^1] expansions or semicolons inside unquoted `$cmakeFlags` there are interpreted, but this immediately reminds me that there's a few places in `python-packages/` where we (or at least I) abuse `os.environ.get("cmakeFlags", "").split()` in `setup.py` and the like. Notably, this abuse won't work with `cmakeFlagsArray`... This `split()` only "interprets" whitespaces, not semicolons, so it's implicitly "ok" for `cmakeFlags`, but it's far from obvious

Leads to two conclusions:

1. Work required to make python-packages and the like support `*Array` variables which are not exported in the environment.
2. We should rather fix those "abusive callers" than avoid passing them the inputs by moving them to `*Array` variables?

[^1]: ```bash
      ❯ flags="; echo foo"
      ❯ echo $flags
      ; echo foo
      ```
