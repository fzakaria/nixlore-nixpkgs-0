From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.pkgsStatic.pkgsLLVM.hello` != `pkgs.pkgsLLVM.pkgsStatic.hello`
Date: Mon, 18 Aug 2025 16:24:03 +0000
Message-ID: <434755.c3197600025@nixpkgs.nixlore.dev>
In-Reply-To: <434755@nixpkgs.nixlore.dev>
References: <434755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434755#issuecomment-3197600025
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected; package set variants don’t currently compose, which is a bug‐ish, but it’s not clear what the semantics should be and there is a lot of systems‐related clean‐up required to give them sound‐seeming semantics without breaking stuff. See https://github.com/NixOS/nixpkgs/pull/380342 and the many linked PRs. cc @wolfgangwalther

(I’d still personally lean towards just banning them nesting and having “variant selection” be something outside of the actual package set. You can construct a static LLVM package set by specifying that in the system at package set instantiation time, and that has clear semantics.)
