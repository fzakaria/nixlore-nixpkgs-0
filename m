From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 16:54:14 +0000
Message-ID: <431336.c3160892311@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336#issuecomment-3160892311
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, I think the failing test is explained by the fact that we set `DEPS_CLJ_TOOLS_DIR` to the nix store which makes the auto-installer fail because it's read only:
> 
> ```
> Exception in thread "main" java.io.FileNotFoundException: /nix/store/[...]-babashka-1.12.206/clojure_tools/TRANSACTION_START (Permission denied)
> ```
> 
> (The `FileNotFoundException` is a bit misleading here, note the "Permission denied" at the end of the line)
> 
> So a better approach would be to somehow get rid of setting `DEPS_CLJ_TOOLS_DIR`!

Yes, you could go that route as well. It seems that if we set DEPS_CLJ_TOOLS_DIR to a read-only dir, we must also set DEPS_CLJ_TOOLS_VERSION. If we don't set DEPS_CLJ_TOOLS_DIR, we don't need to set DEPS_CLJ_TOOLS_VERSION. But that seems to require patching deps.clj, which is tricky since we are not building from source.

> Arguably, this could be considered an upstream issue as anyone who invokes `deps.clj` through babashka with either of these environment variables set will (unknowingly) affect both processes. Perhaps babashka should unset environment variables which affect itself when spawning subprocesses?

It sounds like controlling the tools dir used is the intended behavior, even for subprocesses. This works fine for a writeable babashka install because it can auto-download whatever version it needs, even if the parent process and subprocess use different versions.

Noting https://github.com/borkdude/deps.clj/issues/123 as basically the same issue with another distribution.
