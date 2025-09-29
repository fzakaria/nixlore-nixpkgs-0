From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Mon, 29 Sep 2025 19:33:03 +0000
Message-ID: <435428.rc2389045658@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383591373@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383591373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2389045658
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

I just question that this is testing anything meaningful at all. I suppose it tests that the options from the profile which *aren't* overridden by the test are bootable, but the core idea of the profile is that it's bashless and we aren't testing that *that's* bootable. I really feel like if we're going to test this, we need to test it properly.

I mean it's not like this will be a channel blocker, so it doesn't matter all that much anyway and I'm willing to be overruled on this. I just think that testing the functionality we're trying to provide is the important thing.
