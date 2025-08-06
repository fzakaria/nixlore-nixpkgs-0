From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 20:20:11 +0000
Message-ID: <431336.c3161480537@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336#issuecomment-3161480537
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, you could go that route as well. It seems that if we set DEPS_CLJ_TOOLS_DIR to a read-only dir, we must also set DEPS_CLJ_TOOLS_VERSION. If we don't set DEPS_CLJ_TOOLS_DIR, we don't need to set DEPS_CLJ_TOOLS_VERSION. But that seems to require patching deps.clj, which is tricky since we are not building from source.

Indeed. Since building from source is quite involved (at least with stock `nixpkgs`), I looked into patching the pre-built jar and it turns out to be feasible (`deps.clj` is not AOT compiled). See #431575 for an alternative fix :pray: 

Side note: While implementing this, I realized that we only provide nixified clojure tools with the [wrapper](https://github.com/nixos/nixpkgs/blob/ce01daebf8489ba97bd1609d185ea276efdeb121/pkgs/development/interpreters/babashka/wrapped.nix#L38-L45)! So we could advise users to use the `babashka-unwrapped` package for such use-cases instead... but this is quite non-obvious so I think it still makes sense to try make the wrapper support this case.

> It sounds like controlling the tools dir used is the intended behavior, even for subprocesses. This works fine for a writeable babashka install because it can auto-download whatever version it needs, even if the parent process and subprocess use different versions.

True!

> Noting [borkdude/deps.clj#123](https://github.com/borkdude/deps.clj/issues/123) as basically the same issue with another distribution.

Right, not quite the same issue but similar. I would expect other distros which try to package clojure tools along with babashka to run into the same issue we have here, as well, since the system-wide install directory would usually not be user-writable either.
