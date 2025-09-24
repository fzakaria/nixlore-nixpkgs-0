From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 13:46:26 +0000
Message-ID: <445583.rc2375865325@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375865325
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # check needs nightly, see:
> +  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3322330559
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram  $out/bin/ringboard-egui --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
> +    install -m 444 -D egui/ringboard-egui.desktop $out/share/applications/ringboard-egui.desktop
> +    install -Dm644 logo.jpeg -t $out/share/icons/hicolor/1024x1024/

I think it would be better to rename `logo.jpeg` to `ringboard.jpg` when installing so that the icon can be resolved dynamically.

```suggestion
    install -Dm644 logo.jpeg $out/share/icons/hicolor/1024x1024/ringboard.jpg
```
