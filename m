From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 13:24:51 +0000
Message-ID: <524444.c4544431876@nixpkgs.nixlore.dev>
In-Reply-To: <524444@nixpkgs.nixlore.dev>
References: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444#issuecomment-4544431876
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation makes sense (hoogle DBs over large package sets do blow the arg-length limit), but I think adding `docPackages` to `passAsFile` may not do what's intended here — wanted to flag it before it lands.

Reading `hoogle.nix`: `docPackages` is consumed purely at **eval time** inside `buildCommand`, via `lib.concatMapStringsSep "\n" (...) docPackages` (around L85-94) — it gets expanded into the build script *string* during Nix evaluation. There's no shell-level `$docPackages` / `$docPackagesPath` reference anywhere in the build, so `passAsFile` on it wouldn't be picked up by the builder. `passAsFile` also expects string-coercible attrs, and `docPackages` is a list of derivations, so coercing it is at best a no-op file nothing reads (at worst an eval error).

The thing that actually carries the length is the fully-expanded `buildCommand` string itself — which `passAsFile = [ "buildCommand" ]` already covers. So the existing entry should already be doing the heavy lifting.

If you're still hitting "command line length exceeded" with `buildCommand` already in `passAsFile`, could you share the failing build / package set? That'd help pin down where the limit is actually being hit — happy to dig in. Either way, thanks for chasing this; large-closure hoogle builds are a real pain point.
