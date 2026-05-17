From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Sun, 17 May 2026 15:50:35 +0000
Message-ID: <521148.c4471275818@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4471275818
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While going against the trend of putting everything into `pkgs/by-name`, this PR makes it possible to override `fastfetchMinimal`.

Alternatively, you could move this into `passthru.minimal` in the `fastfetch` drv, so it can be accessed via `fastfetch.minimal`, and then add a `warnAlias` from `fastfetchMinimal` to `fastfetch.minimal`. Would have the advantage that everything fastfetch related is in one file, so we don't as easily forget adding the `minimal` override when introducing a new parameter (like in https://github.com/NixOS/nixpkgs/pull/519824#discussion_r3235685442).

Another idea would be to add a `minimal` overridable parameter (defaulting to `false`) and then change our feature flag defaults from `true` to `!minimal`. Then you could simply define `fastfetchMinimal = fastfetch.override { minimal = true; }` (or `fastfetch.passthru.minimal = fastfetch.override { minimal = true; }`). See https://github.com/NixOS/nixpkgs/blob/d818f074830ff2e9cf0b1523bc03a9f060aba0f8/pkgs/by-name/bo/bozohttpd/package.nix for example.
