From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: crash on STL export
Date: Sat, 23 May 2026 19:52:16 +0000
Message-ID: <520125.c4526375933@nixpkgs.nixlore.dev>
In-Reply-To: <520125@nixpkgs.nixlore.dev>
References: <520125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520125#issuecomment-4526375933
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is as suspected, there is a fair few Qt packages with this issue, trying to invoke FileChooser, ColorPicker etc. via GTK.
Until something like https://github.com/NixOS/nixpkgs/pull/507455 gets merged as a comprehensive fix, packages have to be individually wrapped. In the meantime, you can extend `XDG_DATA_DIRS` as such:
```Nix
environment.extraInit = ''
  export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
'';
``` 
This workaround applies to any other Qt application that would otherwise crash on GNOME/etc.
