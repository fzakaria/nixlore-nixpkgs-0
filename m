From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Fri, 26 Sep 2025 14:44:56 +0000
Message-ID: <445583.rc2382646156@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2380942760@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2380942760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2382646156
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    install -m 444 -D egui/ringboard-egui.desktop $out/share/applications/ringboard-egui.desktop
> +    install -Dm644 logo.jpeg $out/share/icons/hicolor/1024x1024/ringboard.jpeg
> +    # Initializing a GUI can be quite slow, so GUI clients make their windows invisible when closed rather than completely quitting.
> +    # To reopen the window, a special file can be deleted which wakes the GUI via inotify.
> +    # If, instead, a new instance of the GUI is opened, this special file is used to first check for a previously running instance of the GUI and kill it if it exists.
> +    # https://alexsaveau.dev/blog/projects/performance/clipboard/ringboard/ringboard#gui-startup-latency-and-long-lived-client-windows
> +    sed -i "s|Exec=ringboard-egui|Exec=$(echo /bin/sh -c \"ps -p \`cat /tmp/.ringboard/\$USER.egui-sleep 2\> /dev/null\` \> /dev/null 2\>\\\&1 \\\&\\\& exec rm -f /tmp/.ringboard/\$USER.egui-sleep \\\|\\\| exec $out/bin/ringboard-egui\")|g" $out/share/applications/ringboard-egui.desktop
> +    sed -i "s|Icon=ringboard|Icon=$out/share/icons/hicolor/1024x1024/ringboard.jpeg|g" $out/share/applications/ringboard-egui.desktop

I apologize for the word `better`. My concern was that the errors seemed related to quoting problems. Avoiding nested syntax may simplify debugging, and that was the reason for my suggestion.

However, using `desktop-file-edit` was just an optional suggestion. As the current `sed` implementation appears to be working correctly, I'm happy to mark this discussion as resolved.
