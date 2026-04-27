From: "gian-reto" <gian-reto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 27 Apr 2026 11:31:50 +0000
Message-ID: <498572.c4326601544@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4326601544
X-GitHub-Login: gian-reto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the latest changes on my X13s (`aarch64-linux`) yesterday, and everything still works great, including the `.desktop` entry. Except for the app icon, which is broken. I think it's because the desktop entry now contains `Icon=helium`, which means the icon is expected to be named `helium.png`. However, when I inspect the package in the Nix store, the icon file contained in the package is named `chromium.png`.

So I think the icon either has to be renamed to $browserName.png, or the desktop file needs to be patched to use `Icon=chromium`. The former is probably a bit cleaner, IMO.

Edit: Even though the icon is named chromium.png, it contains the correct icon for Helium.
