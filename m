From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Mon, 28 Sep 2026 15:46:01 +0000
Message-ID: <567698.rc4124180777@nixpkgs.nixlore.dev>
In-Reply-To: <567698.rc4117482305@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.rc4117482305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4124180777
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      # buildbox-casd finds `buildbox-fuse` on PATH and defaults to real
> +      # FUSE-based staging, which needs `/dev/fuse` and a working mount
> +      # path (via setuid `fusermount3`) that the Nix build sandbox can't
> +      # provide; that's why the plain derivation check has to force the
> +      # hardlink/copy stager instead. Running here as a VM test instead

Fair point — removed the setuid fusermount3 mention in e90082bbb2ae. Applied the same fix to the equivalent comments in the sibling buildstream/buildstream-plugins-community NixOS VM tests too, since they carried the same stale claim (branches shymega/buildstream-nixos-test @ 9ab16c362df8 and shymega/add-bst-plugins-community @ 22cf636be635).
