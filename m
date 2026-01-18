From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.beets: use fixed-point arguments
Date: Sun, 18 Jan 2026 17:05:53 +0000
Message-ID: <477084.rc2702572617@nixpkgs.nixlore.dev>
In-Reply-To: <477084.rc2702486708@nixpkgs.nixlore.dev>
References: <477084@nixpkgs.nixlore.dev> <477084.rc2702486708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477084#discussion_r2702572617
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

It seems I had a misunderstanding about this test. I thought it was somehow a replacement for testing `pluginOverrides`.

I just started using beets, I don't have any experience from before #452540

I needed to add an external plugin and was looking at the derivation to figure out how to do this. There I found the comment:
```
  ** python3.pkgs.beets.override {
  **   pluginOverrides = {
  **     alternatives = {
  **       enable = true;
  **       propagatedBuildInputs = [ beets-alternatives ];
  **     };
  **   };
  ** }
  ```

So I did just that. The problem was that  #467091 breaks it because `passthru.pluins.all` depends on the `passthru.plugins.overrides` but it is not using the overrides of the finalAttrs but of the base package.

This PR does fix that. However, the issue I have mentioned should have been caught by a test.  You have mentioned that there exist tests for the two examples of `pluginOverrides`, and if that is true then I want to apologize for my oversight, however I have not seen any, and it is true that #464091 broke the example I quoted.
