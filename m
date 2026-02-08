From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Sun, 08 Feb 2026 17:41:09 +0000
Message-ID: <447604.c3867717585@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3867717585
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should what's here be `glide-browser-unwrapped`, and then have `glide-browser = wrapFirefox glide-browser-unwrapped { ... };` in `all-packages.nix`?

Many of the other Firefox forks do this same thing, with Librewolf being another example that you can see in `pkgs/by-name` for reference:

https://github.com/NixOS/nixpkgs/blob/83be6b8dba83f3baac15e202bf1b6f112684b9cc/pkgs/top-level/all-packages.nix#L9900-L9939

[`wrapFirefox`](https://github.com/NixOS/nixpkgs/blob/83be6b8dba83f3baac15e202bf1b6f112684b9cc/pkgs/applications/networking/browsers/firefox/wrapper.nix) does a ton of really useful integration work with desktop items, allowing declarative preferences, making sure all of the required libraries are available at runtime, working with native messaging hosts supplied by nix packages, etc.
