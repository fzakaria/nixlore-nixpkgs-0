From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Tue, 20 Oct 2026 14:38:07 +0000
Message-ID: <576413.rc4326256446@nixpkgs.nixlore.dev>
In-Reply-To: <576413.patch.2c82a3528c1e@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev> <576413.patch.2c82a3528c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#discussion_r4326256446
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -91,8 +113,7 @@ buildGoModule (finalAttrs: {
>  
>      # skip tests requiring network access, root/CAP_NET_ADMIN,
>      # or network state the sandbox doesn't provide
> -    # skip libtelio tests as the package lacks meshnet support
> -    go test $(go list ./daemon/... | grep -v /daemon/vpn/nordlynx/libtelio) -skip \
> +    go test ./daemon/... -skip \

This `-skip` doesn't concatenate: each quoted line below becomes a separate shell word, so `-skip` only gets `'Test.*FileList_RealURL|'`, whose trailing `|` matches every test name. Building this PR, all `./daemon/...` packages report `[no tests to run]` (including `daemon/dns` with the hosts-readonly tests). A single-string pattern plus `-tags "telio drop cdnrc"` fixes it, since a hand-written checkPhase doesn't get `tags`.
