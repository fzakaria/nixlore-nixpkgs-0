From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 08:11:04 +0000
Message-ID: <445583.rc2374887541@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2374887541
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3322330559
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram  $out/bin/ringboard-egui --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
> +    install -m 444 -D egui/ringboard-egui.desktop $out/share/applications/ringboard-egui.desktop
> +    install -Dm644 logo.jpeg -t $out/share/icons/hicolor/1024x1024/
> +    sed -i "s|Exec=ringboard-egui|Exec=$(echo /bin/sh -c \"ps -p \`cat /tmp/.ringboard/\$USER.egui-sleep 2\> /dev/null\` \> /dev/null 2\>\\\&1 \\\&\\\& exec rm -f /tmp/.ringboard/\$USER.egui-sleep \\\|\\\| exec $out/bin/ringboard-egui\")|g" $out/share/applications/ringboard-egui.desktop

I would really like a comment here if possible. Is it killing existing processes when you run the command from the desktop item? If so, why would that be desirable?
