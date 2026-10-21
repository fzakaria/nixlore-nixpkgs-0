From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Wed, 21 Oct 2026 10:27:04 +0000
Message-ID: <575504.rc4335702776@nixpkgs.nixlore.dev>
In-Reply-To: <575504.patch.ffa068ad2450@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev> <575504.patch.ffa068ad2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504#discussion_r4335702776
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -17,16 +17,24 @@
> [...]
> +  cargoHash = "sha256-/dVCPkDGgvDEUnCb1EfH2Y0Yn48h4mYuUben0GNwvoo=";
> +
> +  patches = [
> +    # cargo-auditable runs `cargo metadata --features <features of the crate being
> +    # built>` and cargo applies that list to every workspace member. easytier has a
> +    # feature named "smoltcp", but easytier-core only reaches smoltcp through
> +    # `dep:smoltcp`, so cargo aborts with "does not have feature `smoltcp`".
> +    ./0001-restore-implicit-smoltcp-feature.patch

Is this related to https://github.com/rust-secure-code/cargo-auditable/issues/124?  If so, please link to it.
