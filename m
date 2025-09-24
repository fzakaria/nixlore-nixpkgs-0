From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 15:02:34 +0000
Message-ID: <445583.rc2376105899@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2375869064@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2375869064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2376105899
X-GitHub-Login: h7x4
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

I suppose it's because it's a jpg. Generally, the icons should be resolved without extension: https://specifications.freedesktop.org/icon-theme-spec/latest/#icon_lookup

I don't think the extra time spent looking for the icon is a big issue. I think it's often recommended not to hardcode it, to let programs pick scale by themselves.

But I suppose it doesn't really matter in this case, both since a jpg can't be resolved and since there's only one size.

Feel free to mark as resolved
