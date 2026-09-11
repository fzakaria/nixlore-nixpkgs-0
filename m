From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 11 Sep 2026 18:56:46 +0000
Message-ID: <527821.rc3992460496@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435634365@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435634365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3992460496
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +#
> +# SPDX-License-Identifier: MIT
> +{ lib, ... }:
> +{
> +  name = "iocaine";
> +  meta.maintainers = with lib.maintainers; [ poz ];
> +
> +  nodes = {

There's still a fair bunch of sandboxing happening in the process, and by running this in an nspawn test we don't actually test the service with the sandboxing applied. So I'd prefer this to stay a VM test, even with the length limitation not existing anymore.
