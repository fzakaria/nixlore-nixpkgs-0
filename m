From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 10:46:50 +0000
Message-ID: <504327.rc3021287840@nixpkgs.nixlore.dev>
In-Reply-To: <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3021287840
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> +    $out/bin/yb-gen-man $out/share/man/man1
> +  '';
> +
> +  passthru = {
> +    # Tier-2 NixOS VM integration test: runs yb-piv-harness against a virtual
> +    # smart card (vsmartcard-vpcd + piv-authenticator) inside a NixOS VM,
> +    # exercising the full PIV stack without physical hardware.
> +    tests.integration = testers.nixosTest {

why is this inline instead of in `nixos/tests`?
