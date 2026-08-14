From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Fri, 14 Aug 2026 01:25:31 +0000
Message-ID: <552327.c5288338129@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5288338129
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If I set `QT_STYLE_OVERRIDE` to `Oxygen` and run `qt5ct`, it crashes too.
> 
> Why are you doing that? Just set Oxygen style in the qt5ct GUI

I was trying to set the style to Oxygen in the qt5ct GUI. It saved to qt5ct.conf, but once I restart qt5ct with the changed qt5ct.conf it also crashes.

> > Oxygen being simultaneously available and invalid suggests that there is at least something wrong with the style.
> 
> Launch any crashing application with `QT_DEBUG_PLUGINS=1` and provide output


Here is the output of `QT_STYLE_OVERRIDE=Oxygen QT_DEBUG_PLUGINS=1 nix shell nixpkgs#vlc -c vlc 2>vlc.log`

[vlc.log](https://github.com/user-attachments/files/31050008/vlc.log)

The most interesting line seems to be line 458:

```
QLibraryPrivate::loadPlugin failed on "/nix/store/frk3d1pad28fkmva8y5v61nz83rbfp5v-oxygen-6.7.4-qt5/lib/qt-5.15.19/plugins/styles/oxygen5.so" : "Cannot load library /nix/store/frk3d1pad28fkmva8y5v61nz83rbfp5v-oxygen-6.7.4-qt5/lib/qt-5.15.19/plugins/styles/oxygen5.so: (liboxygenstyle5.so.6: cannot open shared object file: No such file or directory)"
```
