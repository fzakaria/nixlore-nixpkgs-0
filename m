From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pond: init at 0-unstable-2025-01-03
Date: Wed, 16 Sep 2026 19:56:04 +0000
Message-ID: <560094.rc4030196750@nixpkgs.nixlore.dev>
In-Reply-To: <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev> <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094#discussion_r4030196750
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pond/package.nix b/pkgs/by-name/po/pond/package.nix

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail "gcc" "$CC" \
      --replace-fail "-lcurses" "-lncurses"
  '';
```
We need to add this line in postPatch so it uses clang instead of gcc for darwin
