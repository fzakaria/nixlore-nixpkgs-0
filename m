From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.beets: use fixed-point arguments
Date: Sun, 18 Jan 2026 15:02:02 +0000
Message-ID: <477084.rc2702486708@nixpkgs.nixlore.dev>
In-Reply-To: <477084.patch.a615e9dcab27@nixpkgs.nixlore.dev>
References: <477084@nixpkgs.nixlore.dev> <477084.patch.a615e9dcab27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477084#discussion_r2702486708
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -483,8 +488,45 @@ buildPythonPackage {
> [...]
> +            mkdir -p beetsplug/my_special_plugin
> +            touch beetsplug/my_special_plugin/__init__.py
> +          '';
> +          passthru = lib.recursiveUpdate oldAttrs.passthru {
> +            plugins.builtins.my_special_plugin = { };
> +          };
> +        }
> +      );

I was about to write an issue because the documented way to add external plugins at the top of the document was not working. This PR fixes the issue correctly.

My gripe with this test is that it tests overriding the builtin plugins via `overrideAttrs` instead of using the `pluginOverrides` parameter via a plain `override`.

Completely ignoring my own preference for writing overrides, I think that the test should cover the way that the documentation/comment at the top of the file recommends adding plugins. Alternatively the comment should be adjusted.
