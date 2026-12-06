From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix slow startup
Date: Sun, 06 Dec 2026 09:38:43 +0000
Message-ID: <597934.c7455266502@nixpkgs.nixlore.dev>
In-Reply-To: <597934@nixpkgs.nixlore.dev>
References: <597934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597934#issuecomment-7455266502
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does your XDG_DATA_DIRS look like in the environment you run wireshark from?

Here's mine, from NixOS with GNOME:
```
$ echo $XDG_DATA_DIRS | tr : '\n'
/nix/store/7ycdag2rvsblph9zxqsbz1rfcd9c2gcs-gnome-console-50.0/share
/nix/store/7dgld6wia3mm6zs4vmj7fy7r81whssji-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1
/nix/store/95mlr2nq8fzlhxbzfn7baxj0inkgibjv-gtk4-4.22.5/share/gsettings-schemas/gtk4-4.22.5
/nix/store/7ycdag2rvsblph9zxqsbz1rfcd9c2gcs-gnome-console-50.0/share/gsettings-schemas/gnome-console-50.0
/nix/store/ki0ira4zbvm4jizbdnalh77cf2dxknbw-gnome-session-50.1/share
/nix/store/7dgld6wia3mm6zs4vmj7fy7r81whssji-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1
/nix/store/y85fhjgspgibczwvfhd4ywax4kdghhkv-gnome-settings-daemon-50.1/share/gsettings-schemas/gnome-settings-daemon-50.1
/nix/store/ki0ira4zbvm4jizbdnalh77cf2dxknbw-gnome-session-50.1/share/gsettings-schemas/gnome-session-50.1
/nix/store/ki0ira4zbvm4jizbdnalh77cf2dxknbw-gnome-session-50.1/share
/nix/store/98dx5a8hwqczqh4wq65z460ni6c50iw0-gnome-mimeapps/share
/nix/store/1arzq0bjqkxbsgpy4mpgk4h55xry0gsn-desktops/share
/home/bf/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/bf/.nix-profile/share
/nix/profile/share
/home/bf/.local/state/nix/profile/share
/etc/profiles/per-user/bf/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/0s6435s38033jyvd8d50qcwy62m3rma5-gnome-shell-50.6/share/gsettings-schemas/gnome-shell-50.6
/nix/store/0s6435s38033jyvd8d50qcwy62m3rma5-gnome-shell-50.6/share
/nix/store/0s6435s38033jyvd8d50qcwy62m3rma5-gnome-shell-50.6/share
```
My wireshark starts instantly (<1 sec) on latest git master branch.
