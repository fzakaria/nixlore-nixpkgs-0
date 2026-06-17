From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 17:20:22 +0000
Message-ID: <518061.c4733346153@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4733346153
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, nevermind, got it working! librewolf wasn't happy with symlinkJoin apparently. the below nixpkgs overlay has worked. hurrah!

https://github.com/user-attachments/assets/cfbac0c5-37a0-4fad-927e-e82bb80c5a0f
```nix
    nixpkgs.overlays = [
      (_: prev: {
        librewolf-bin-unwrapped = prev.librewolf-bin-unwrapped.overrideAttrs (old: {
          postInstall =
            (old.postInstall or "")
            + ''
              echo 'pref("general.config.sandbox_enabled", false);' \
                >> "$out/lib/librewolf-bin-${prev.librewolf-bin-unwrapped.version}/defaults/pref/local-settings.js"
            '';
        });
      })
    ];
```
