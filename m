From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 14:43:05 +0000
Message-ID: <479767.c3755213802@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#issuecomment-3755213802
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the patch with idea and confirm it fixes the scale and cursor. It is unclear why build time env affects this. 

Is it because these flags are missing? https://github.com/NixOS/nixpkgs/blob/54671be46b6c40328559e3c06b7b31a919455b00/pkgs/development/compilers/openjdk/generic.nix#L451C1-L462C8

```
    NIX_LDFLAGS = lib.concatStringsSep " " (
      lib.optionals (!headless) [
        "-lfontconfig"
        "-lcups"
        "-lXinerama"
        "-lXrandr"
        "-lmagic"
      ]
      ++ lib.optionals (!headless && enableGtk) [
        (if atLeast11 then "-lgtk-3" else "-lgtk-x11-2.0")
        "-lgio-2.0"
      ]
    );
```
