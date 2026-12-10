From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trgui-ng: Slow and not functional
Date: Thu, 10 Dec 2026 11:24:56 +0000
Message-ID: <515584.c7584372423@nixpkgs.nixlore.dev>
In-Reply-To: <515584@nixpkgs.nixlore.dev>
References: <515584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515584#issuecomment-7584372423
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on a fresh nixos machine with niri (wayland) I am hitting an issue similar to the `No GSettings schemas are installed on the system` issue, which also results in a crash. It is produced when opening a torrent from a file:

```
(TrguiNG:62142): GLib-GIO-ERROR **: 00:19:55.862: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    62142 abort (core dumped)  XDG_DATA_DIRS= TrguiNG
```

It was similar to https://github.com/NixOS/nixpkgs/issues/111368 and was fixed by providing a GTK3 file picker.

I got this to fix the issue, have not yet tried to fix the package itself:
```
XDG_DATA_DIRS="$XDG_DATA_DIRS:/nix/store/0z43apyqdhws0s0n51m67lyd9m95fx95-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52" TrguiNG
```
