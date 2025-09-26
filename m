From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Fri, 26 Sep 2025 11:33:21 +0000
Message-ID: <445583.rc2382099508@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2380942760@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2380942760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2382099508
X-GitHub-Login: magnetophon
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

It seems ``desktop-file-edit`` has trouble parsing the shell command, or maybe I'm doing it wrong.
```bash
    desktop-file-edit \
      --set-key="Exec" --set-value="$(echo /bin/sh -c \"ps -p \`cat /tmp/.ringboard/\$USER.egui-sleep 2\> /dev/null\` \> /dev/null 2\>\\\&1 \\\&\\\& exec rm -f /tmp/.ringboard/\$USER.egui-sleep \\\|\\\| exec $out/bin/ringboard-egui\")" \
      --set-icon="$out/share/icons/hicolor/1024x1024/ringboard.jpeg" \
    $out/share/applications/ringboard-egui.desktop
```
Gives me:
```
ringboard-egui.desktop: error: value "/bin/sh -c "ps -p `cat /tmp/.ringboard/$USER.egui-sleep 2> /dev/null` > /dev/null 2>\\&1 \\&\\& exec rm -f /tmp/.ringboard/$USER.egui-sleep \\|\\| exec" for key "Exec" in group "Desktop Entry" contains a non-escaped character '`' in a quote, but it should be escaped with two backslashes ("\\`")
ringboard-egui.desktop: error: value "/bin/sh -c "ps -p `cat /tmp/.ringboard/$USER.egui-sleep 2> /dev/null` > /dev/null 2>\\&1 \\&\\& exec rm -f /tmp/.ringboard/$USER.egui-sleep \\|\\| exec" for key "Exec" in group "Desktop Entry" contains a non-escaped character '$' in a quote, but it should be escaped with two backslashes ("\\$")
ringboard-egui.desktop: error: value "/bin/sh -c "ps -p `cat /tmp/.ringboard/$USER.egui-sleep 2> /dev/null` > /dev/null 2>\\&1 \\&\\& exec rm -f /tmp/.ringboard/$USER.egui-sleep \\|\\| exec" for key "Exec" in group "Desktop Entry" contains a non-escaped character '`' in a quote, but it should be escaped with two backslashes ("\\`")
ringboard-egui.desktop: error: value "/bin/sh -c "ps -p `cat /tmp/.ringboard/$USER.egui-sleep 2> /dev/null` > /dev/null 2>\\&1 \\&\\& exec rm -f /tmp/.ringboard/$USER.egui-sleep \\|\\| exec" for key "Exec" in group "Desktop Entry" contains a quote which is not closed
Error on file "ringboard-egui.desktop": Failed to validate the created desktop file
```

I tried to get a working version by experimenting locally on the cli, but I was not able to.
If you'd like to try for yourself, the ``.desktop`` file is here:
``wget https://github.com/SUPERCILEX/clipboard-history/raw/refs/heads/master/egui/ringboard-egui.desktop``
