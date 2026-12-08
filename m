From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Tue, 08 Dec 2026 18:47:47 +0000
Message-ID: <589626.rc4845911337@nixpkgs.nixlore.dev>
In-Reply-To: <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev> <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#discussion_r4845911337
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix

Why are these needed? Does the build break without these set? I'd also rather they be set in an env block, like this, if they are needed:

```suggestion
  env = lib.optionalAttrs stdenv.cc.isGNU {
    AR = lib.getExe' stdenv.cc.cc "gcc-ar";
    RANLIB = lib.getExe' stdenv.cc.cc "gcc-ranlib";
  };
```
