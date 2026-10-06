From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 13:21:52 +0000
Message-ID: <516038.rc4195777414@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4195777414
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    webkitgtk_4_1
> +    glib-networking
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +  ];
> +
> +  # Patch source to use system postgres install
> +  postPatch =

The client checks GitHub for updates and offers to install them through `tauri-plugin-updater`, which can't work for a Nix package. Since the hook builds a deb bundle, the binary may even be marked as a deb install, in which case the updater would try `pkexec dpkg -i`. Other Tauri packages (e.g. overlayed, music-assistant-desktop) clear the updater endpoints; with an empty list check() errors, useUpdateCheck catches it, and the prompt never shows:
```nix
substituteInPlace packages/client/tauri.conf.json \
  --replace-fail '"https://github.com/JMBeresford/retrom/releases/latest/download/latest.json"' ""
```
