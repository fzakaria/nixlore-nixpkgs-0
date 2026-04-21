From: "dimbtp" <dimbtp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 12:08:45 +0000
Message-ID: <512052.c4288393488@nixpkgs.nixlore.dev>
In-Reply-To: <512052@nixpkgs.nixlore.dev>
References: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052#issuecomment-4288393488
X-GitHub-Login: dimbtp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it works with

```nix
postBuild =
  lib.optionalString stdenv.hostPlatform.isLinux ''
    if [ -e $out/share/applications/nvim.desktop ]; then
      rm $out/share/applications/nvim.desktop
      substitute ${neovim-unwrapped}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
        --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
    fi
  ''
```

What do you think?
