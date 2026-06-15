From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 15:30:16 +0000
Message-ID: <531744.c4709546683@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4709546683
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there is a bootstrapping issue with `pkgsCross` & this build as… only the final bin, `mirth3` should be cross compiled for the target platform. ~~Poking around `nix repl`, I see the corresponding unit to `targetPrefix` is `nativePrefix`~~ which is untrue after trying :sweat_smile:. `stdenv` docs mention `depsBuildBuild = [ buildPackages.stdenv.cc ];`.
