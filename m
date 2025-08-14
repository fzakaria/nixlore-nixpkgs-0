From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Thu, 14 Aug 2025 19:20:43 +0000
Message-ID: <429180.rc2277525839@nixpkgs.nixlore.dev>
In-Reply-To: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev> <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#discussion_r2277525839
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      Puppy reinforcement is an Anki add-on that displays
> +      images in variable intervals while learning.
> +
> +      The default puppy images can be replaced with custom ones at the user_files directory
> +
> +      The config options for withConfig can be found at
> +      https://github.com/glutanimate/puppy-reinforcement/blob/v${finalAttrs.version}/src/puppy_reinforcement/config.md
> +    '';

```suggestion
    longDescription = ''
      The options to configure this add-on can be found [here](https://github.com/glutanimate/puppy-reinforcement/blob/v${finalAttrs.version}/src/puppy_reinforcement/config.md).
      Extra images can also be added with `userFiles`.
      
      Example:
      
      ```nix
      pkgs.ankiAddons.puppy-reinforcement.withConfig {
        config = {
          encourage_every = 5;
        };
        userFiles = ./my-folder-of-the-most-cute-dogos;
      }
      ```
    '';
```
