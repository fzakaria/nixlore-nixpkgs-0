From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add dependency for theming support
Date: Sun, 01 Mar 2026 17:51:59 +0000
Message-ID: <495267.c3980617951@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267#issuecomment-3980617951
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this is the right approach, the only other package that references this `plasma-integration` explicitly is `google-chrome`.

This seems to add bunch of plugins to the wrapper but doesn't change anything when building, could you check if it works without this patch when run like this:
```terminal 
QT_PLUGIN_PATH=$(nix build --print-out-paths nixpkgs#kdePackages.plasma-integration)/lib/qt-6/plugins/ eden
```
