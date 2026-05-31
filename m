From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Sun, 31 May 2026 16:54:16 +0000
Message-ID: <506992.rc3330594011@nixpkgs.nixlore.dev>
In-Reply-To: <506992.rc3330454969@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev> <506992.rc3330454969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#discussion_r3330594011
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    glib-networking
> +    openssl
> +    webkitgtk_4_1
> +  ];
> +
> +  desktopItem = makeDesktopItem {

Good eye, I'm not sure how I have missed linking the desktop item to the package's output. The `copyDesktopItems` hook seems pretty nifty, but I haven't noticed it in any packages I was referencing.

Desktop items could probably use more documentation, so I'll put writing up a wiki article on my todo list.
