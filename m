From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 10:23:23 +0000
Message-ID: <594593.rc4730995154@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4730995154
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix

`callPackage` will always pass `pkgs.pnpm` here, overriding the `? pnpm_12` default and making `pnpm_12` unused. If this package specifically requires `pnpm_12`, let's drop `pnpm` from the arguments and use `pnpm_12` directly (or bind `pnpm = pnpm_12` in a `let` block). Otherwise, we can just remove `pnpm_12`.
