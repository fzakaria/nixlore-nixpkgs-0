From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 07:12:35 +0000
Message-ID: <426211.c3087587476@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3087587476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why https://github.com/NixOS/nixpkgs/actions/runs/16358006170/job/46220573630?pr=426211 is unhappy but the eval CI passed, by the way?

This error happened in `pkgs/by-name/ev/evil-winrm/package.nix`. This package is a by-name package, so nixpkgs-vet checks it. But this package doesn't have `meta.platforms` set, so hydra won't build it - thus we don't eval it either.
