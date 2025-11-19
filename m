From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-gui: crash on startup
Date: Wed, 19 Nov 2025 15:51:07 +0000
Message-ID: <463087.c3553441596@nixpkgs.nixlore.dev>
In-Reply-To: <463087@nixpkgs.nixlore.dev>
References: <463087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463087#issuecomment-3553441596
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more investigation and tracked it down to the `XDG_DATA_DIRS` environment variable.

While comparing the value of this variable between my GNOME 48 system generation and the GNOME 49 one, I noticed that the gtk3 gsettings schemas directory is missing.

GNOME 48:
```
/nix/store/a06y8w8ibilh2f5jwj4d3c565mgxhvgb-gnome-console-48.0.1/share
/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0
/nix/store/hviykw3vn2gbvfjqlk9sgha9fwkrlk49-gtk4-4.18.6/share/gsettings-schemas/gtk4-4.18.6
/nix/store/a06y8w8ibilh2f5jwj4d3c565mgxhvgb-gnome-console-48.0.1/share/gsettings-schemas/gnome-console-48.0.1
/nix/store/sdr0q7c4l5675zxd9gi1bw6balk8yh06-gnome-mimeapps/share
/nix/store/0ls258rffyqaa0n6ajng2rfyibdsqf8l-desktops/share
/home/wheels/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/wheels/.nix-profile/share
/nix/profile/share
/home/wheels/.local/state/nix/profile/share
/etc/profiles/per-user/wheels/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/vnas9wqlh98w1hn4z45i72gxbbzp25ls-gnome-shell-48.4/share/gsettings-schemas/gnome-shell-48.4
/nix/store/605hfwj1kmm73isp2597va20v7lwg17z-gnome-session-48.0/share
/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0
--> /nix/store/7a7q00p33dfr35x3j9hqkklmlvnhv5rn-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49
/nix/store/2ldavd7sprmnfg06n6mj20lfrvmkvg4z-gnome-settings-daemon-48.1/share/gsettings-schemas/gnome-settings-daemon-48.1
/nix/store/605hfwj1kmm73isp2597va20v7lwg17z-gnome-session-48.0/share/gsettings-schemas/gnome-session-48.0
/nix/store/vnas9wqlh98w1hn4z45i72gxbbzp25ls-gnome-shell-48.4/share
``` 

GNOME 49:
```
/nix/store/793r7bdl3rcb196m7f7y5i7vv3fbbx3s-gnome-console-49.1/share
/nix/store/1zpgrxi5nakqkdd2k2rwrm37kbhqmdz5-gsettings-desktop-schemas-49.0/share/gsettings-schemas/gsettings-desktop-schemas-49.0
/nix/store/g30p06w25silq9pyzahfyrnflwaqa0yi-gtk4-4.20.2/share/gsettings-schemas/gtk4-4.20.2
/nix/store/793r7bdl3rcb196m7f7y5i7vv3fbbx3s-gnome-console-49.1/share/gsettings-schemas/gnome-console-49.1
/nix/store/lfn7ysm801kf5682z4hl7gljphiiy3c6-gnome-session-49.1/share
/nix/store/1zpgrxi5nakqkdd2k2rwrm37kbhqmdz5-gsettings-desktop-schemas-49.0/share/gsettings-schemas/gsettings-desktop-schemas-49.0
/nix/store/g30p06w25silq9pyzahfyrnflwaqa0yi-gtk4-4.20.2/share/gsettings-schemas/gtk4-4.20.2
/nix/store/30q0iwjfvwjs9lwafxxr6w2q6kj72wvd-gnome-settings-daemon-49.1/share/gsettings-schemas/gnome-settings-daemon-49.1
/nix/store/lfn7ysm801kf5682z4hl7gljphiiy3c6-gnome-session-49.1/share/gsettings-schemas/gnome-session-49.1
/nix/store/l0a279p94mwzf009c5hnrg08qnp1pbll-gnome-mimeapps/share
/nix/store/xq5lkqxdapvg53j8956lbixc2i9cb51y-desktops/share
/home/wheels/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/wheels/.nix-profile/share
/nix/profile/share
/home/wheels/.local/state/nix/profile/share
/etc/profiles/per-user/wheels/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/6dc7anndciy081a70r6mksjn26xivhdr-gnome-shell-49.1/share/gsettings-schemas/gnome-shell-49.1
/nix/store/6dc7anndciy081a70r6mksjn26xivhdr-gnome-shell-49.1/share
```

I used Home Manager to re-add this directory to `XDG_DATA_DIRS` and the problem went away
```nix
# resolves to /nix/store/jg2rkynnxask3m29clsak49mg73nb2y1-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51
xdg.systemDirs.data = [
  "${pkgs.gtk3}/share/gsettings-schemas/gtk+3-${pkgs.gtk3.version}"
];
```

@NixOS/gnome I think you are the appropriate ones to ping here. Is this expected behavior or a regression?
