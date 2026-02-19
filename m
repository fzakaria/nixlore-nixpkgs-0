From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passes: use buildPackages to fix crosscompiling
Date: Thu, 19 Feb 2026 12:58:55 +0000
Message-ID: <491759.rc2827739412@nixpkgs.nixlore.dev>
In-Reply-To: <491759.patch.ffd77e0d0629@nixpkgs.nixlore.dev>
References: <491759@nixpkgs.nixlore.dev> <491759.patch.ffd77e0d0629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491759#discussion_r2827739412
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix

Actually let's instead do this in `postPatch`
```nix
substituteInPlace ./src/meson.build \
  --replace-fail "conf.set('PYTHON', python.find_installation('python3').full_path())" "conf.set('PYTHON', '${
    lib.getExe (python3.withPackages (pp: [ pp.pygobject3 ]))
  }')"
```
And remove the changes you did and python from nativeBuildInputs
https://github.com/pablo-s/passes/blob/e80b468bf8cc8a10c0b965882be5379de3f1955f/src/meson.build#L45
