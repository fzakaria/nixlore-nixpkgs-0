From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:31:45 +0000
Message-ID: <581925.rc4528252828@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528252828
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    # the builder joins its own arguments to this string with a backslash-newline,
> +    # so a newline here would start a second shell command.
> +    lib.optionalString (starsectorPath != null) " --set-default STARSECTOR_DIR ${starsectorPath}"
> +  }";
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/applications"
> +    cat > "$out/share/applications/trios.desktop" <<EOF

We have [`pkgs.makeDesktopItem`](https://noogle.dev/f/pkgs/makeDesktopItem/) and `stdenv.mkDerivation` takes `desktopItems` attr list: 
```nix
desktopItems = [
  (makeDesktoItem {
    # ...
  })
];

```
