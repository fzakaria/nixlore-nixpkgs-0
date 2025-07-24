From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Thu, 24 Jul 2025 11:38:40 +0000
Message-ID: <427219.c3113123768@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113123768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand why this doesn't throw in #426629, though.

Ah, the eval error only appears deeper into the package. `meta.available` can be evaluated fine, even on darwin. Thus, attrpath generation created the attrpath, but outpath evaluation silently skipped it (due to using nix-env).

This is what I observed in https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3109232541.
