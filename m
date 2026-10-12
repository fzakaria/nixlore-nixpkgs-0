From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivado: add vivado package
Date: Mon, 12 Oct 2026 21:19:23 +0000
Message-ID: <573308.c6132797362@nixpkgs.nixlore.dev>
In-Reply-To: <573308@nixpkgs.nixlore.dev>
References: <573308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573308#issuecomment-6132797362
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a stab at something similar for vivado 2023.2 a while back: https://git.grimmauld.de/Grimmauld/praktikum-ahe/src/branch/master/nix/vivado.nix

A lot of similar stuff, with some improvements i think you can make.

`install_config.txt` could just be a normal text file instead of shell strings (line 66 in mine), maybe using `substitute` (as i did) or written using nix using `writeText` if you want to expand variables.

I'd like making sure the vendored JRE is not used, e.g. by removing it outright (line 62-63 in mine). I see you set the interpreter to our JRE, which is less hacky than the `ln` i did, but making sure with an `rm` would still be nice.

The custom builder script is awful, please just don't. Use the build helpers we have. (mine isn't a great example, i forgot to reinstate pre/post hooks on install phase, but you get the idea).

`patchShebangs` and `patchelf` is also verbose about the patching it does, you don't really need to echo those `done` lines.

Also these should use `finalAttrs` fixpoint pattern (yes, i didn't do that in mine either when i wrote it, but whatever - upstream nixpkgs standards should be better than some random uni project of mine).

Lastly, i am VERY skeptical on introducing more dependents on `gtk2`. It is in the process of being removed, see #410814. Is this absolutely strictly necessary? I understand this is basically the last version of vivado that is viable to package like this, and i appreciate the attempt. But if it already would depend on garbage we'd much rather delete entirely, i am not sure it'd be appropriate to introduce this anachronism of software here.
