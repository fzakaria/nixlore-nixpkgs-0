From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canoe: init at 0.5.1
Date: Thu, 30 Jul 2026 14:49:57 +0000
Message-ID: <540094.rc3683703246@nixpkgs.nixlore.dev>
In-Reply-To: <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
References: <540094@nixpkgs.nixlore.dev> <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540094#discussion_r3683703246
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canoe/package.nix b/pkgs/by-name/ca/canoe/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    fontconfig
> +  ];
> +
> +  cargoHash = "sha256-qMzqyZ6dSyIYhsXBjvtSiX4pptKP+6G3fze8NSPeza4=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/wayland-sessions
> +  '';

```suggestion
  postInstall =
    let
      desktopItem = makeDesktopItem {
        name = "canoe";
        desktopName = "Canoe";
        comment = finalAttrs.meta.description;
        exec = "${lib.getExe river} -c ${finalAttrs.meta.mainProgram}";
      };
    in
    ''
      install -Dm644 ${desktopItem}/share/applications/canoe.desktop -t $out/share/wayland-sessions/
    '';
```
I think I might have suggested using `desktopItems`, but I missed that it was supposed to be in a special directory.  This should do the trick.
