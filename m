From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Tue, 23 Dec 2025 17:45:30 +0000
Message-ID: <471304.rc2643886457@nixpkgs.nixlore.dev>
In-Reply-To: <471304.rc2643841382@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.rc2643841382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2643886457
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp ${pac-cmd}/bin/pac $out/bin/pac
> +    chmod +x $out/bin/pac
> +    install -m 444 -D gephgui/public/gephlogo.png $out/share/icons/hicolor/512x512/apps/geph5.png
> +    wrapProgram $out/bin/gephgui-wry --prefix PATH : "$out/bin"

```suggestion
    gappsWrapperArgs+=(
      --suffix PATH : ${lib.makeBinPath [ pac-cmd ]}
    )
```
