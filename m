From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 17:15:54 +0000
Message-ID: <448444.rc2411326228@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403881606@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403881606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2411326228
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -198,6 +198,16 @@ let
> [...]
> +          # After the build is complete, it also installs the rock.
> +          # If no argument is given, it looks for a rockspec in the current directory
> +          # but some packages have several rockspecs in their source directory so
> +          # we force the use of the upper level since it is
> +          # the sole rockspec in that folder
> +          # maybe we could reestablish dependency checking via passing --rock-trees
> +          nix_debug "ROCKSPEC $rockspecFilename"
> +          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}

I uhhh

Well I tried that earlier and well...

Pretty sure when I did that I forgot this fairly important thing...

`doInstallCheck = true;`

Doing this would indeed allow us to move the tests to InstallCheckPhase and not move the build from installPhase to buildPhase, it does work technically.

---

My own mistakes out of the way:

I forsee a problem with this though.

People in nixpkgs, to override the default check, have ALL been overriding checkPhase, there was no installCheckPhase to override.

Overriding the checkPhase and its associated hooks are actually one of the most common overrides, probably in part because it doesn't work correctly.

In addition theres actually also a hook that runs if checkPhase is empty which would also need to change to run on installCheckPhase instead

I would also need to change the associated documentation which tells you to override checkPhase to override tests, and not only do I think that would be a much bigger change, I also don't really like writing docs in my free time XD

Moving the tests seems like a worse idea. There would be a lot of overrides in nixpkgs to change from doing that way, and would break more people's packages both inside and outside of nixpkgs.

---

In contrast, moving the build back to the build phase and just building it straight to $out as far as I can tell won't break any existing packages.

I dont think you can `--tree=.` either, because then you also capture the extra files in the root, you do have to actually make a new temp dir for it, and then, if you do that, will the tests run from the right place and know about that dir? TBH I do not know, I think we might have to then add `--tree=$ourtempdir` to the checkPhase and also the check hook, but I can test that out I suppose to see if I do that, do I need to add the arg to tests or not. Or maybe that extra dir can be added to the generated luarocks config? That would be more work for me to figure out how to do but possible I think and probably the way to go if that is needed.
