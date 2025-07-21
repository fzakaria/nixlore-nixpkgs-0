From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Mon, 21 Jul 2025 04:29:35 +0000
Message-ID: <427039.rc2218161139@nixpkgs.nixlore.dev>
In-Reply-To: <427039.r3036465110@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev> <427039.r3036465110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#discussion_r2218161139
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A CLI tool for downloading files using XDCC written in Rust";
> +    homepage = "https://github.com/guilherme-n-l/xdcc-cli";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jreiml ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    mainProgram = "xdcc-cli";

```suggestion
  meta = {
    description = "A CLI tool for downloading files using XDCC written in Rust";
    homepage = "https://github.com/guilherme-n-l/xdcc-cli";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [  ];
    platforms = lib.platforms.unix;
    mainProgram = "xdcc-cli";
```
jreiml isn't a Nixpkgs maintainer, therefore she doesn't have a `lib.maintainers.jreiml` variable assigned. You must add yourself[^1] (most preferably) and/or another _willing_ person (optionally), who has a maintainer entry in Nixpkgs.

[^1]: might need to add an entry to `maintainers/maintainer-list.nix` in a separate commit (not a separate PR!) that precedes your edits
