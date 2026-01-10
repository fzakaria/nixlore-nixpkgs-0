From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-bindgen-cli_0_2_106: init at 0.2.106
Date: Sat, 10 Jan 2026 00:06:07 +0000
Message-ID: <475122.rc2677982391@nixpkgs.nixlore.dev>
In-Reply-To: <475122.rc2656242947@nixpkgs.nixlore.dev>
References: <475122@nixpkgs.nixlore.dev> <475122.rc2656242947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475122#discussion_r2677982391
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1653,7 +1653,7 @@ mapAliases {
>    warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
>    warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
>    warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
> -  wasm-bindgen-cli = wasm-bindgen-cli_0_2_105;
> +  wasm-bindgen-cli = wasm-bindgen-cli_0_2_106;

I don't actually think this is a breaking change, since no in-tree package uses the bare `wasm-bindgen-cli` alias, they all pin to specific versions.

(or at least I think so, based on the output from `git grep "wasm-bindgen-cli_" upstream/nixos-25.11 -- "pkgs/by-name/"`)

I'm also pretty sure this follows the same pattern as all previous `wasm-bindgen-cli` updates, so I'm hesitant to remove this part.
