From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Mon, 01 Sep 2025 05:19:04 +0000
Message-ID: <438728.c3240888892@nixpkgs.nixlore.dev>
In-Reply-To: <438728@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#issuecomment-3240888892
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok my findings are that if it is desired for tests to run, probably a nixos vm test needs to be created. The start is: 
```nix
  preCheck = ''
    substituteInPlace tests/common/mod.rs \
      --replace-fail '"./target/debug/tv"' '"./target/${stdenv.hostPlatform.rust.cargoShortTarget}/${finalAttrs.buildType}/tv"'
  '';
```
then there are many failures with os error 13 due to a pty not being available. And most tests require a pty.

So in conclusion, I think disabling tests right now is a good idea.
