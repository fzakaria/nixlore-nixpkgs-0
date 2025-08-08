From: "AndrewBastin" <AndrewBastin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Fri, 08 Aug 2025 19:36:17 +0000
Message-ID: <432035.rc2263851452@nixpkgs.nixlore.dev>
In-Reply-To: <432035.r3101973734@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.r3101973734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2263851452
X-GitHub-Login: AndrewBastin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  sources = {
> +    x86_64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/x64/agent-cli-package.tar.gz";
> +      hash = "sha256-AwwfNJU4+ndvO5DAY7cfpKBVqQz7QiCB4IPY57Ri2iQ=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/arm64/agent-cli-package.tar.gz";
> +      hash = "sha256-ikoxUvpLMngDOlHawq7i69mOcPGkV8q1capDU83QMWs=";

I have a hash mismatch here when running `nixpkgs-review pr 432035` in `aarch64-linux`:

```
error: hash mismatch in fixed-output derivation '/nix/store/n9a4kvn56a0bd3m20rlpnl39msy87gy3-agent-cli-package.tar.gz.drv':
         specified: sha256-ikoxUvpLMngDOlHawq7i69mOcPGkV8q1capDU83QMWs=
            got:    sha256-AwwfNJU4+ndvO5DAY7cfpKBVqQz7QiCB4IPY57Ri2iQ=
error: 1 dependencies of derivation '/nix/store/rl5px64f125fhr3qaz1anqr642c4kdmy-cursor-agent-2025.08.08-f57cb59.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f1wlvvnbwz1d7dfndw89qrfzrwsw5a2h-review-shell.drv' failed to build
```

Notably, this seems to be the hash defined here in `x86_64-linux`.

Interestingly, when I tried running this derivation initially it went through but failed executing the app because the `node` and `rg` executables here were the `x86_64` rather than `aarch64`.

My hunch is Cursor folks messed up between the two architectures and swapped it around. They then later updated the binaries which probably broke the hashes and fixed the downloads.

@josh probably that is what happened around with you as well.
