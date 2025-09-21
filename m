From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openproject-cli: init at 0.5.3
Date: Sun, 21 Sep 2025 18:50:40 +0000
Message-ID: <445022.rc2366347328@nixpkgs.nixlore.dev>
In-Reply-To: <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
References: <445022@nixpkgs.nixlore.dev> <445022.patch.815be1567e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445022#discussion_r2366347328
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject-cli/package.nix b/pkgs/by-name/op/openproject-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postInstall = ''
> +    # Create the canonical alias
> +    ln -s "$out/bin/openproject-cli" "$out/bin/op"
> +
> +    # Set a writable HOME to avoid /homeless-shelter errors
> +    export HOME="$PWD/tmp-home"
> +    mkdir -p "$HOME"

This may not be spelled correctly
```suggestion
  nativeBuildInputs = [ installShellFiles writableTmpDirAsHomeHook ];

  postInstall = ''
    # Create the canonical alias
    ln -s "$out/bin/openproject-cli" "$out/bin/op"
```
