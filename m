From: "DJManas" <DJManas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Mon, 01 Dec 2025 22:32:06 +0000
Message-ID: <464965.c3599243193@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3599243193
X-GitHub-Login: DJManas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Sorry guys, I am pretty new here, but why to use webkit 4.0 from old version of nixos, cant the version 4.1 be used? At least in unstable nixpkgs?

I know that 4.1 is not supported by citrix, but I just did quick test and it seems to be working better, than with 4.0 in 25.05 (at least for me).

All I had to do was symlinks to new libraries (well I did more with help of AI, because the official package is missing webkit_4_0 parameter, but I guess if it was prefilled with the 4.1 package, only the symlinks could be made.

```
    postBuild = ''
      ln -sf $out/lib/libwebkit2gtk-4.1.so.0 $out/lib/libwebkit2gtk-4.0.so.37
      ln -sf $out/lib/libjavascriptcoregtk-4.1.so.0 $out/lib/libjavascriptcoregtk-4.0.so.18
    '';
```
