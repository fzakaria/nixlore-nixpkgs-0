From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Sun, 27 Sep 2026 23:40:15 +0000
Message-ID: <567698.rc4117482305@nixpkgs.nixlore.dev>
In-Reply-To: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4117482305
X-GitHub-Login: Skyb0rg007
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

If this is just a permissions issue, could you just create an unprivileged user + mount namespace? That gives you CAP_SYS_ADMIN, which lets you create fuse mounts.
