From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:14:56 +0000
Message-ID: <543078.rc4009657783@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.da5f434bcccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009657783
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -92,6 +92,29 @@ in
>        default = !config.boot.isContainer;
>      };
>  
> +    displayTargets = lib.mkOption {
> +      internal = true;
> +      default = [ ];
> +      description = "Displays provided by this test machine.";

This test infrastructure cuts across a lot of layers. Is `displayTargets` the best name for this? I know "display" is x11 terminology that corresponds to a x11 server, but IIUC, this is written to be extensible to support wayland someday. Does "display" mean the same thing in that context? Or is it "compositor"? (not a wayland expert).

I acknowledge that improving the name might be impossible. But the description needs some elaboration to explain the nuance. At the very least, I'm confused when I see an option named "display targets" and documentation that uses the term "display". It leaves me wondering what the difference is between a display target and a plain old display.
