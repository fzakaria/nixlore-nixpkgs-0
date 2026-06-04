From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 06:08:49 +0000
Message-ID: <511524.c4619473645@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4619473645
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `leantar` is still copied to $out/bin

```
$ nix-build -A leanPackages.lean4
/nix/store/gj0jdi3h9v480ka5js680dxm9rl4ksnx-lean4-4.30.0
$ ls result/bin/
cadical  lake  lean  leanc  leanchecker  leangz  leanir  leanmake  leantar  mobical
$ readlink result/bin/leantar 
/nix/store/sb8pz30g3yj6xy090kpjcpcwrmpm3493-leangz-0.1.19/bin/leantar
```

and because of this `leangz` appears in the inputs to the `leanPackages.lean4` derivation.

In my experience setting `INSTALL_LEANTAR=OFF` doesn't have the intended effect, instead one has to override the option in `CMakeLists.txt` and `src/CMakeLists.txt` like this
```
substituteInPlace stage0/src/CMakeLists.txt \
  --replace-fail 'option(INSTALL_LEANTAR "Install a copy of leantar" ON)' 'option(INSTALL_LEANTAR "Install a copy of leantar" OFF)'
substituteInPlace src/CMakeLists.txt \
  --replace-fail 'option(INSTALL_LEANTAR "Install a copy of leantar" ON)' 'option(INSTALL_LEANTAR "Install a copy of leantar" OFF)'
  ```
