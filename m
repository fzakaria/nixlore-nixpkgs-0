From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation: fix error message when running in `nix repl`
Date: Sat, 18 Oct 2025 18:28:35 +0000
Message-ID: <452573.c3418725965@nixpkgs.nixlore.dev>
In-Reply-To: <452573@nixpkgs.nixlore.dev>
References: <452573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452573#issuecomment-3418725965
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking throughout lib, do you see this defect other places?

I do see potential issues through `pkgs/`, but not in `lib/`. We do have this "if pos == null" guard scattered around `lib/`:

- https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/lib/derivations.nix#L12-L17
- https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/lib/types.nix#L70-L75
- https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/lib/types.nix#L921
- https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/nixos/lib/testing/call-test.nix#L10-L15

Whereas in `pkgs/`, I see some code that looks guarded, and some that isn't. For example:

- not careful: https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/pkgs/applications/office/libreoffice/default.nix#L670
- careful: https://github.com/NixOS/nixpkgs/blob/a2975bcaf36af01a1279b84ab575fbc12d472b6a/pkgs/applications/video/mpv/scripts/buildLua.nix#L95-L102
