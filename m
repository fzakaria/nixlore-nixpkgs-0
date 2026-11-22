From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joshuto: fix build
Date: Sun, 22 Nov 2026 03:02:52 +0000
Message-ID: <585976.c7073292478@nixpkgs.nixlore.dev>
In-Reply-To: <585976@nixpkgs.nixlore.dev>
References: <585976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585976#issuecomment-7073292478
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not use `dontCargoUseSystemLibs`, I'd like to ban it from Nixpkgs but have not gotten around to it yet. Instead just do a targeted override like:
```nix
preBuild = lib.optionalString !(lib.versionAtLeast finalAttrs.version "0.9.10") ''
    unset LIBGIT2_NO_VENDOR
  '';
