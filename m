From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Wed, 08 Oct 2025 14:28:19 +0000
Message-ID: <449760.rc2414060872@nixpkgs.nixlore.dev>
In-Reply-To: <449760.rc2413331423@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.rc2413331423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2414060872
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -69,38 +73,55 @@ stdenv.mkDerivation {
> [...]
>    # Thunderbird uses "relrhack" to manually process relocations from a fixed offset
>    patchelfFlags = [ "--no-clobber-old-sections" ];
>  
> -  patchPhase = ''
> +  # don't break code signing
> +  dontFixup = stdenv.hostPlatform.isDarwin;
> +
> +  patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''

For reference, here's the folder structure of the two archives:

x86_64-linux
```
$ tree
.
├── application.ini
├── chrome
│   └── icons
│       └── default
│           ├── TB-symbolic.svg
│           ├── calendar-alarm-dialog.png
│           ├── calendar-general-dialog.png
│           ├── default128.png
│           ├── default16.png
│           ├── default22.png
│           ├── default24.png
│           ├── default256.png
│           ├── default32.png
│           ├── default48.png
│           ├── default64.png
│           ├── msgcomposeWindow16.png
│           ├── msgcomposeWindow24.png
│           ├── msgcomposeWindow32.png
│           └── msgcomposeWindow48.png
├── crashhelper
├── crashreporter
├── defaults
│   ├── messenger
│   │   └── mailViews.dat
│   └── pref
│       └── channel-prefs.js
├── dependentlibs.list
├── fonts
│   └── TwemojiMozilla.ttf
├── glxtest
├── icons
│   └── updater.png
├── interesting_serverknobs.json
├── isp
│   ├── Bogofilter.sfd
│   ├── DSPAM.sfd
│   ├── POPFile.sfd
│   ├── SpamAssassin.sfd
│   └── SpamPal.sfd
├── libfreeblpriv3.so
├── libgkcodecs.so
├── liblgpllibs.so
├── libmozavcodec.so
├── libmozavutil.so
├── libmozgtk.so
├── libmozsandbox.so
├── libmozsqlite3.so
├── libmozwayland.so
├── libnspr4.so
├── libnss3.so
├── libnssutil3.so
├── libotr.so
├── libplc4.so
├── libplds4.so
├── librnp.so
├── libsmime3.so
├── libsoftokn3.so
├── libssl3.so
├── libxul.so
├── omni.ja
├── pingsender
├── platform.ini
├── precomplete
├── removed-files
├── rnp-cli
├── rnpkeys
├── thunderbird
├── thunderbird-bin
├── update-settings.ini
├── updater
├── updater.ini
└── vaapitest

10 directories, 63 files
```
x86_64-darwin
```
$ tree
.
└── Contents
    ├── CodeResources
    ├── Frameworks
    │   └── ChannelPrefs.framework
    │       ├── ChannelPrefs
    │       ├── Resources
    │       │   └── Info.plist
    │       └── _CodeSignature
    │           └── CodeResources
    ├── Info.plist
    ├── Library
    │   ├── LaunchServices
    │   │   └── org.mozilla.updater
    │   └── Spotlight
    │       └── thunderbird.mdimporter
    │           └── Contents
    │               ├── Info.plist
    │               ├── MacOS
    │               │   └── thunderbird-mdimport
    │               ├── Resources
    │               │   ├── English.lproj
    │               │   │   ├── InfoPlist.strings
    │               │   │   └── schema.strings
    │               │   └── schema.xml
    │               └── _CodeSignature
    │                   └── CodeResources
    ├── MacOS
    │   ├── XUL
    │   ├── crashhelper
    │   ├── crashreporter.app
    │   │   └── Contents
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── crashreporter
    │   │       ├── PkgInfo
    │   │       ├── Resources
    │   │       │   ├── English.lproj
    │   │       │   │   └── InfoPlist.strings
    │   │       │   └── crashreporter.icns
    │   │       └── _CodeSignature
    │   │           └── CodeResources
    │   ├── libfreebl3.dylib
    │   ├── libgkcodecs.dylib
    │   ├── liblgpllibs.dylib
    │   ├── libmozavcodec.dylib
    │   ├── libmozavutil.dylib
    │   ├── libmozglue.dylib
    │   ├── libnss3.dylib
    │   ├── libotr.dylib
    │   ├── librnp.dylib
    │   ├── libsoftokn3.dylib
    │   ├── media-plugin-helper.app
    │   │   └── Contents
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── Thunderbird Media Plugin Helper
    │   │       ├── PkgInfo
    │   │       ├── Resources
    │   │       │   └── English.lproj
    │   │       │       └── InfoPlist.strings
    │   │       └── _CodeSignature
    │   │           └── CodeResources
    │   ├── pingsender
    │   ├── plugin-container.app
    │   │   └── Contents
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── plugin-container
    │   │       ├── PkgInfo
    │   │       ├── Resources
    │   │       │   └── English.lproj
    │   │       │       └── InfoPlist.strings
    │   │       └── _CodeSignature
    │   │           └── CodeResources
    │   ├── rnp-cli
    │   ├── rnpkeys
    │   ├── thunderbird
    │   └── updater.app
    │       └── Contents
    │           ├── Frameworks
    │           │   └── UpdateSettings.framework
    │           │       ├── Resources
    │           │       │   └── Info.plist
    │           │       ├── UpdateSettings
    │           │       └── _CodeSignature
    │           │           └── CodeResources
    │           ├── Info.plist
    │           ├── MacOS
    │           │   └── org.mozilla.updater
    │           ├── PkgInfo
    │           ├── Resources
    │           │   ├── English.lproj
    │           │   │   ├── InfoPlist.strings
    │           │   │   └── MainMenu.nib
    │           │   │       ├── classes.nib
    │           │   │       ├── info.nib
    │           │   │       └── keyedobjects.nib
    │           │   └── updater.icns
    │           └── _CodeSignature
    │               └── CodeResources
    ├── PkgInfo
    ├── Resources
    │   ├── application.ini
    │   ├── dependentlibs.list
    │   ├── en.lproj
    │   │   └── InfoPlist.strings
    │   ├── interesting_serverknobs.json
    │   ├── isp
    │   │   ├── Bogofilter.sfd
    │   │   ├── DSPAM.sfd
    │   │   ├── POPFile.sfd
    │   │   ├── SpamAssassin.sfd
    │   │   └── SpamPal.sfd
    │   ├── omni.ja
    │   ├── platform.ini
    │   ├── precomplete
    │   ├── removed-files
    │   ├── res
    │   │   ├── MainMenu.nib
    │   │   │   ├── classes.nib
    │   │   │   ├── info.nib
    │   │   │   └── keyedobjects.nib
    │   │   └── cursors
    │   │       ├── arrowN.png
    │   │       ├── arrowN@2x.png
    │   │       ├── arrowS.png
    │   │       ├── arrowS@2x.png
    │   │       ├── cell.png
    │   │       ├── cell@2x.png
    │   │       ├── colResize.png
    │   │       ├── colResize@2x.png
    │   │       ├── help.png
    │   │       ├── help@2x.png
    │   │       ├── move.png
    │   │       ├── move@2x.png
    │   │       ├── rowResize.png
    │   │       ├── rowResize@2x.png
    │   │       ├── sizeNE.png
    │   │       ├── sizeNE@2x.png
    │   │       ├── sizeNESW.png
    │   │       ├── sizeNESW@2x.png
    │   │       ├── sizeNS.png
    │   │       ├── sizeNS@2x.png
    │   │       ├── sizeNW.png
    │   │       ├── sizeNW@2x.png
    │   │       ├── sizeNWSE.png
    │   │       ├── sizeNWSE@2x.png
    │   │       ├── sizeSE.png
    │   │       ├── sizeSE@2x.png
    │   │       ├── sizeSW.png
    │   │       ├── sizeSW@2x.png
    │   │       ├── vtIBeam.png
    │   │       ├── vtIBeam@2x.png
    │   │       ├── zoomIn.png
    │   │       ├── zoomIn@2x.png
    │   │       ├── zoomOut.png
    │   │       └── zoomOut@2x.png
    │   ├── thunderbird.icns
    │   └── updater.ini
    └── _CodeSignature
        └── CodeResources

52 directories, 110 files
```
