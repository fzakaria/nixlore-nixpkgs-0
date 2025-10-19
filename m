From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qview: migrate to `Qt6` and add `HEIF` support
Date: Sun, 19 Oct 2025 07:53:49 +0000
Message-ID: <453428.c3419315438@nixpkgs.nixlore.dev>
In-Reply-To: <453428@nixpkgs.nixlore.dev>
References: <453428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453428#issuecomment-3419315438
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build appears to be failing on `darwin` due to a `sandboxProfile`. Specifically, `("__sandboxProfile","(allow file-read* (subpath \"/usr/share/icu\"))\n")`, which is being set by `qtbase` [here](https://github.com/NixOS/nixpkgs/blob/f8faf457beb5367d10fd9271331629d5d609705e/pkgs/development/libraries/qt-5/modules/qtbase.nix#L189).

The sandbox needs to be relaxed to allow the use of a `sandboxProfile`.
