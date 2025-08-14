From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gtk{3,4}: get X11 out of the closure on Darwin
Date: Thu, 14 Aug 2025 20:47:55 +0000
Message-ID: <428426.rc2277692982@nixpkgs.nixlore.dev>
In-Reply-To: <428426.patch.90da7745b290@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev> <428426.patch.90da7745b290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426#discussion_r2277692982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix

Looking at Meson files in `at-spi2-core` repo, X11 only appears to be used by three components: `at-spi-bus-launcher` and `at-spi2-registryd` (services), and libatspi (library mostly used by accessibility tools, notably: `orca`, `chromium`, `gnome-shell`, `onboard`). Only the latter makes sense as a package dependency and I doubt any of those programs work on Darwin (except for `chromium` – but I doubt it would be using libatspi on that platform).

Actually, I would expect ATK to be the only component needed on Darwin and that is only because it is mandatory dependency of GTK 3.
