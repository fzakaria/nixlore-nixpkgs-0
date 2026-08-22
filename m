From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapOBS: Fails to build
Date: Sat, 22 Aug 2026 15:53:59 +0000
Message-ID: <555398.c5381273884@nixpkgs.nixlore.dev>
In-Reply-To: <555398@nixpkgs.nixlore.dev>
References: <555398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555398#issuecomment-5381273884
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `programs.obs-studio` module wraps OBS for you, so you are double-wrapping OBS.
you can either:
- remove your `obs` package and specify your plugins in `programs.obs-studio.plugins`
- set `programs.obs-studio.package = null` and add your `obs` package to `environment.systemPackages` manually
