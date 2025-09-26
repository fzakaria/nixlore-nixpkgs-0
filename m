From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Fri, 26 Sep 2025 22:15:38 +0000
Message-ID: <435428.rc2383591373@nixpkgs.nixlore.dev>
In-Reply-To: <435428.patch.0e0be1398ad9@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.patch.0e0be1398ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2383591373
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/bashless.nix b/nixos/tests/activation/bashless.nix
> @@ -0,0 +1,49 @@
> [...]
> +# with the bashless profile. For this, however, we have to re-enable bash. It
> +# thus, doesn't really test much of the behavior we care about.
> +
> +{ lib, ... }:
> +
> +{
> +
> +  name = "activation-bashless";

I question the meaningfulness of this test. IMO what we really need to be testing is that you can *actually* boot with a bashless system. As is the test is basically just testing that you can boot without `/bin/sh`.

I think we could probably make a test that's either based on a repart image of a real bashless config, or based on `nixos-install`'ing a real bashless config to a disk image (I'm somewhat partial to `nixos-install` in the test to prevent hydra from uploading a new NixOS disk image to the cache on every eval). We boot a VM with that disk and wait for signs of life, like a server or output on serial or something. But the point is to check that we have actually booted with the bashless profile as intended.
