From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 17:11:50 +0000
Message-ID: <484571.c3812652573@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3812652573
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll just need to allow local networking, I guess

Annoyingly, I couldn't simply `__darwinAllowLocalNetworking = true` on `iserv-proxy`. It's the derivation that's ran that needs it, but since we don't know at eval time what needs TemplateHaskell, we'd always need to enable it for at least `pkgsStatic` on darwin.

Maybe I can relax that requirement via https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553888243. It wouldn't work for wine but don't think we need it there anyway.
