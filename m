From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Thu, 08 Oct 2026 20:47:26 +0000
Message-ID: <564651.c6068755595@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6068755595
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, expanding it out to
```nix
  strictDeps =
    if attrs.strictDeps or false then
      warn "Explicitly setting `strictDeps = true;' for Python package ${name} is redundant" true
    else
      true;
```
would probably be nicer.
Ideally, this kind of check would be conditioned on something like `config.checkMeta`, so only Nixpkgs CI has to pay the cost. Of course, this isn't under `meta`, and it's a tiny cost - but just the ideal solution.
