From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: drop `-Werror` (gcc-16 fix)
Date: Tue, 29 Sep 2026 21:21:05 +0000
Message-ID: <568386.rc4138451163@nixpkgs.nixlore.dev>
In-Reply-To: <568386.patch.47342693cedb@nixpkgs.nixlore.dev>
References: <568386@nixpkgs.nixlore.dev> <568386.patch.47342693cedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568386#discussion_r4138451163
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix

we have a bunch of -Wno-error down here from older versions, too. i wonder if it'd be reasonable to simplify this all to something like this? specifying `-Wno-error` here would save the patching above too, i think.
```nix
env.NIX_CFLAGS_COMPILE = toString [
  "-std=gnu17"
  "-Wno-error"
  # Avoid GL_GLEXT_VERSION double definition
  " -DNO_SDL_GLEXT"
];
```
(but regardless, if we're removing `-Werror`, we can certainly remove the `-Wno-error=something` lines down here in the `NIX_CFLAGS_COMPILE`.)
