From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 14:45:29 +0000
Message-ID: <445583.rc2376056022@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2375869064@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2375869064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2376056022
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    install -m 444 -D egui/ringboard-egui.desktop $out/share/applications/ringboard-egui.desktop
> +    install -Dm644 logo.jpeg -t $out/share/icons/hicolor/1024x1024/
> +    # Initializing a GUI can be quite slow, so GUI clients make their windows invisible when closed rather than completely quitting.
> +    # To reopen the window, a special file can be deleted which wakes the GUI via inotify.
> +    # If, instead, a new instance of the GUI is opened, this special file is used to first check for a previously running instance of the GUI and kill it if it exists.
> +    # https://alexsaveau.dev/blog/projects/performance/clipboard/ringboard/ringboard#gui-startup-latency-and-long-lived-client-windows
> +    sed -i "s|Exec=ringboard-egui|Exec=$(echo /bin/sh -c \"ps -p \`cat /tmp/.ringboard/\$USER.egui-sleep 2\> /dev/null\` \> /dev/null 2\>\\\&1 \\\&\\\& exec rm -f /tmp/.ringboard/\$USER.egui-sleep \\\|\\\| exec $out/bin/ringboard-egui\")|g" $out/share/applications/ringboard-egui.desktop
> +    sed -i "s|Icon=ringboard|Icon=$out/share/icons/hicolor/1024x1024/logo.jpeg|g" $out/share/applications/ringboard-egui.desktop

If I just apply your previous suggestion plus remove this line, the program has no icon in the menu.
Presumably because the icon is installed as ``ringboard.jpg`` but the ``.desktop`` has ``ringboard`` without extension.
So either I install the logo without extension, or I modify the ``.desktop``.
Which do you prefer?

Also: wouldn't the icon be found faster with a hard-coded path, instead of having to resolve it dynamically?
