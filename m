From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: migrate to by-name
Date: Sat, 01 Nov 2025 22:21:21 +0000
Message-ID: <457621.rc2483976267@nixpkgs.nixlore.dev>
In-Reply-To: <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
References: <457621@nixpkgs.nixlore.dev> <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457621#discussion_r2483976267
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1308,10 +1308,6 @@ with pkgs;
> [...]
>    cdemu-daemon = callPackage ../applications/emulators/cdemu/daemon.nix { };
>  
> -  dosbox = callPackage ../applications/emulators/dosbox {
> -    SDL = if stdenv.hostPlatform.isDarwin then SDL else SDL_compat;
> -  };
> -
>    fceux-qt5 = fceux.override { ___qtVersion = "5"; };
>    fceux-qt6 = fceux.override { ___qtVersion = "6"; };

The removal of the dosbox definition changes behavior on Darwin systems. Previously, Darwin used the original SDL library, but now it will use SDL_compat (since SDL is aliased to SDL_compat at line 8516). This behavioral change on Darwin should be documented in the commit message or tested to ensure dosbox still works correctly on macOS.
