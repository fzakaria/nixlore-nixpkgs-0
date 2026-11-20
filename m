From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 16:02:03 +0000
Message-ID: <590812.c7044196205@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#issuecomment-7044196205
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave it another try, It crashes:
>
> ```
> Exception Type:    EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
> Termination Reason:  Namespace CODESIGNING, Code 2, Invalid Page
> 
> Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
> 0   Electron Framework    electron::fuses::IsRunAsNodeEnabled() + 4
> 1   ShogiHome
> 2   dyld                  start + 6992
> ...
> ```
I am unable to reproduce. I tested again on macOS 27.2 and on a builder with macOS 15.8.3, using `/nix/store/72w2bn1rfwfy82ng1fy5zy8dvadcw53z-shogihome-1.30.0` built from the PR head (`f51ab2ef2c47`). Could you run these commands from your store path and share the result?
```
codesign -v --verbose=2 "Applications/ShogiHome.app/Contents/Frameworks/Electron Framework.framework/Versions/A/Electron Framework"
./Applications/ShogiHome.app/Contents/MacOS/ShogiHome
sw_vers -productVersion
```
https://github.com/user-attachments/assets/2bea8b75-57cc-4798-a62f-27badea1ccd4
