From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Sun, 07 Dec 2025 09:41:55 +0000
Message-ID: <467636.c3621864164@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3621864164
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me, on 25.11 the scaling and cursor was off.
I fixed it by not using XWayland and switching to native wayland:
```nix
idea-ultimate = pkgs.jetbrains.idea-ultimate.override {
  forceWayland = true;
};
```
Works for all jetbrains ides (goland, rider, etc)
