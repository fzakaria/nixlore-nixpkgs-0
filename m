From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 17:08:33 +0000
Message-ID: <437567.c3229037828@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3229037828
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also FWIW, why _are_ we doing `passthru.man` instead of `outputs = [ "out" "man" ]`? I don't quite understand the difference here, which could definitely just be inexperience talking.

If we do `outputs = [ "out" "man" ]`, the man output is part of the `nuspell` derivation. That means the `nuspell` derivation has a dependency on `pandoc`. When `pandoc` is changed, `nuspell` needs to be rebuilt - and all its reverse dependencies (700).

But when we do `passthru.man = ...`, then the `.man` attribute is not considered part of the package. When a downstream package depends on `nuspell` it only depends on everything *without* the man pages. Since `pandoc` is now a dependency of the derivation at `passthru.man` and *not* of `nuspell` itself, a rebuild of `pandoc` will **not** cause `nuspell` to rebuild - and thus also not the 700 reverse dependencies. It will only cause a single rebuild of `nuspell.man`, which is a separate derivation.
