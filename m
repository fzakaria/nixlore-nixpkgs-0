From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Sat, 31 Jan 2026 15:26:08 +0000
Message-ID: <485637.c3828711007@nixpkgs.nixlore.dev>
In-Reply-To: <485637@nixpkgs.nixlore.dev>
References: <485637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485637#issuecomment-3828711007
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably pedantic, but:

> the shared library started requiring X11, audio libs, etc..., like sdl3 does on nixpkgs.

The actual dependencies for the build did not change. SDL3 both before and after this change has had soft dependencies on these, where they get loaded at runtime if they're available and the program requests the related functionality (eg. loading either X11 or Wayland if a window gets created). Since this is for a headless server, though, I don't believe any of these dependencies ever actually gets used. What changed was that the SDL3 build now includes the note section that lists all these soft dependencies, which `autoPatchelfHook` treats as if they're hard dependencies. That's not to say this solution is a bad option, just that these are more-or-less false dependencies.

If we want to avoid pulling in dependencies on these extra libraries, we could disable [all the features of the SDL3 build](https://github.com/NixOS/nixpkgs/blob/45dbc7635f4da827ad84c014ef434389a4917349/pkgs/by-name/sd/sdl3/package.nix#L47-L61) (and verify the server package still works). It would have the trade-off of not using the binary cache, so it would only really be beneficial for people running it on truly headless systems.
