From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mona-sans: use installFonts hook
Date: Tue, 07 Apr 2026 17:40:56 +0000
Message-ID: <506923.c4201054609@nixpkgs.nixlore.dev>
In-Reply-To: <506923@nixpkgs.nixlore.dev>
References: <506923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506923#issuecomment-4201054609
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the fonts in the old derivation are still present in the new derivation, however there seem to be two extra font files now: `MonaSans-Italic[wdth,wght].ttf` and `MonaSans[wdth,wght].ttf`. Should these two files be included? Or is this an oversight?

Full [diffoscope](https://diffoscope.org/) output:
```
➜ diffoscope old new
--- old
+++ new
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 59        	Blocks: 0          IO Block: 4096   symbolic link
│  Device: 259,1	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/systematic)   Gid: (  100/   users)
│
│ -Modify: 2026-04-07 17:30:02.713196314 +0000
│ +Modify: 2026-04-07 17:30:42.265561688 +0000
│   --- old/share
├── +++ new/share
│ │   --- old/share/fonts
│ ├── +++ new/share/fonts
│ │ │   --- old/share/fonts/truetype
│ │ ├── +++ new/share/fonts/truetype
│ │ │ ├── file list
│ │ │ │ @@ -3,14 +3,15 @@
│ │ │ │  MonaSans-Bold.ttf
│ │ │ │  MonaSans-BoldItalic.ttf
│ │ │ │  MonaSans-ExtraBold.ttf
│ │ │ │  MonaSans-ExtraBoldItalic.ttf
│ │ │ │  MonaSans-ExtraLight.ttf
│ │ │ │  MonaSans-ExtraLightItalic.ttf
│ │ │ │  MonaSans-Italic.ttf
│ │ │ │ +MonaSans-Italic[wdth,wght].ttf
│ │ │ │  MonaSans-Light.ttf
│ │ │ │  MonaSans-LightItalic.ttf
│ │ │ │  MonaSans-Medium.ttf
│ │ │ │  MonaSans-MediumItalic.ttf
│ │ │ │  MonaSans-Regular.ttf
│ │ │ │  MonaSans-SemiBold.ttf
│ │ │ │  MonaSans-SemiBoldItalic.ttf
│ │ │ │ @@ -126,8 +127,9 @@
│ │ │ │  MonaSansSemiExpanded-MediumItalic.ttf
│ │ │ │  MonaSansSemiExpanded-Regular.ttf
│ │ │ │  MonaSansSemiExpanded-SemiBold.ttf
│ │ │ │  MonaSansSemiExpanded-SemiBoldItalic.ttf
│ │ │ │  MonaSansVF[wdth,wght,opsz,ital].ttf
│ │ │ │  MonaSansVF[wdth,wght,opsz].ttf
│ │ │ │  MonaSansVF[wght,opsz,ital].ttf
│ │ │ │ +MonaSansVF[wght,opsz].ttf
│ │ │ │ +MonaSans[wdth,wght].ttf
│ │ │ │ -MonaSansVF[wght,opsz].ttf
```
