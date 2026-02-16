From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Mon, 16 Feb 2026 18:23:02 +0000
Message-ID: <488275.rc2813605110@nixpkgs.nixlore.dev>
In-Reply-To: <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev> <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#discussion_r2813605110
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/0001-fix-duplicate-classes.patch b/pkgs/by-name/mi/mindustry/0001-fix-duplicate-classes.patch

I would've preferred reverting the commit upstream that made this change, but it's been a very trial-and-error thing for Anuken. The following sadly does not work:
```nix
  patches = [
    (fetchpatch2 {
      url = "https://github.com/Anuken/Arc/commit/f690a81c73abc340f80dd82fd2142979113b5e6f.patch";
      hash = "sha256-tj1T7U/L4pbXrOWDXal6OzfeDrdkK2ogiIs81UZqoC8=";
      revert = true;
      stripLen = 1;
      extraPrefix = "Arc/";
      excludes = [ "Arc/arc-core/unsafe/unsafe.jar" ];
    })
  ];
```
