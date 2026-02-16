From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Mon, 16 Feb 2026 03:40:58 +0000
Message-ID: <455707.rc2810523660@nixpkgs.nixlore.dev>
In-Reply-To: <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2810523660
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      # Cannot create file `/homeless-shelter/.config/godot_4_5/projects/...`
> +      export HOME=$TMPDIR
> +      # Link the export-templates to the expected location. The `--export` option expects the templates in the home directory.
> +      mkdir -p $HOME/.local/share/godot_4_5
> +      ln -s ${godot_4_5}/share/godot_4_5/templates $HOME/.local/share/godot_4_5
> +
> +      mkdir -p $out/share/godsvg
> +      godot4 --headless --export-pack ${preset} $out/share/godsvg/godsvg.pck

installation logic to `$out` should go in `installPhase`
```diff
- mkdir -p $out/share/godsvg
- godot4 --headless --export-pack ${preset} $out/share/godsvg/godsvg.pck
+ godot4 --headless --export-pack ${preset} godsvg.pck
```

in `installPhase`
```diff
+ install -Dm444 godsvg.pck $out/share/godsvg/
```
