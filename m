From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 18:39:33 +0000
Message-ID: <536604.rc3501073759@nixpkgs.nixlore.dev>
In-Reply-To: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3501073759
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
> [...]
> +
> +      nativeCheckInputs ? [ ],
> +      # plugin packages to add to the vendor paths of the test fish shell
> +      checkPlugins ? [ ],
> +      # vendor directories to add to the function path of the test fish shell
> +      checkFunctionDirs ? [ ],
> +      # test script to be executed in a fish shell
> +      checkPhase ? "",

issue (blocking): preserve helper defaults

The old helper suppressed upstream configure/build phases and allowed `doCheck` to be set explicitly. Dropping those defaults makes `fishPlugins.tide` run its Makefile and fail on `fish_indent`.

```suggestion
      name ? "fishplugin-${finalAttrs.pname}-${finalAttrs.version}",
      unpackPhase ? "",
      configurePhase ? ":",
      buildPhase ? ":",

      nativeCheckInputs ? [ ],
      # plugin packages to add to the vendor paths of the test fish shell
      checkPlugins ? [ ],
      # vendor directories to add to the function path of the test fish shell
      checkFunctionDirs ? [ ],
      # test script to be executed in a fish shell
      checkPhase ? "",
      doCheck ? checkPhase != "",
```
