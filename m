From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: captive-browser: unsupported flags
Date: Sun, 21 Jun 2026 15:50:39 +0000
Message-ID: <533452.c4762493257@nixpkgs.nixlore.dev>
In-Reply-To: <533452@nixpkgs.nixlore.dev>
References: <533452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533452#issuecomment-4762493257
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e6e263f5879e580c85c221f14aa6b31940e39332/nixos/modules/programs/captive-browser.nix#L26-L39

^This is the bad line within the module, to fix it, try defining the browser args again without that arg:
```nix
  newBrowserArgs =
    chromium:
    concatStringsSep " " [
      ''env XDG_CONFIG_HOME="$PREV_CONFIG_HOME"''
      "${chromium}/bin/chromium"
      "--user-data-dir=\${XDG_DATA_HOME:-$HOME/.local/share}/chromium-captive"
      ''--proxy-server="socks5://$PROXY"''
      "--no-first-run"
      "--new-window"
      "--incognito"
      "-no-default-browser-check"
      "http://cache.nixos.org/"
    ];
```
Then set
```nix
programs.captive-browser.browser = newBrowserArgs pkgs.chromium;
```
Hope it works!
