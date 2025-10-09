From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Thu, 09 Oct 2025 21:48:54 +0000
Message-ID: <435428.rc2418030703@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383591373@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383591373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2418030703
X-GitHub-Login: nikstur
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

The test now tests that the bashless initrd is working as well.

Also added an image based test using repart. I don't know how to quickly implement one using nixos-install and thus opted for an image. Used as much compression as possible to keep the image size small.

Added an option to test-instrumentation to disable the backdoor service to enable testing a bashless image via console output.
