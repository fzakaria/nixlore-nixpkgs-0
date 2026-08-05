From: "sindrenm" <sindrenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Wed, 05 Aug 2026 21:51:13 +0000
Message-ID: <549201.c5197802967@nixpkgs.nixlore.dev>
In-Reply-To: <549201@nixpkgs.nixlore.dev>
References: <549201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549201#issuecomment-5197802967
X-GitHub-Login: sindrenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a reason to downgrade to glaze 7.2.0, or even set those `cmakeFlags`. This works fine for me:
```nix
final: prev: {
  hyprland = prev.hyprland.overrideAttrs (oldAttrs: {
    postPatch = ''
      substituteInPlace CMakeLists.txt --replace-fail "glaze 7...<8" "glaze"
    '' + (oldAttrs.postPatch or "");
  });
}
```
It basically mirrors https://github.com/hyprwm/Hyprland/commit/91f29f2
