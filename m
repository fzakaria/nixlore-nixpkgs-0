From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: fix build on darwin, use mkDerivation/cargoSetupHook
Date: Fri, 17 Oct 2025 12:14:44 +0000
Message-ID: <449525.c3415312602@nixpkgs.nixlore.dev>
In-Reply-To: <449525@nixpkgs.nixlore.dev>
References: <449525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449525#issuecomment-3415312602
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh 
> I'm not sure why the switch from `rustPlatform.buildRustPackage ` to `stdenv.mkDerivation` is necessary, mind adding more context to better my understanding

`rustPlatform.buildRustPackage` runs `cargoSetupHook`, `cargoBuildHook`, `cargoCheckHook`, `cargoInstallHook` while ignoring the Makefile, unless there are hooks before/after the phases calling `make step_name -j$NIX_BUILD_CORES` to run them. Switching to `stdenv.mkDerivation` uses them implicitly, and the Makefile [already runs cargo `build`/`test`](https://github.com/newsboat/newsboat/blob/89a63d9d5823f81a8dedfcef307b6b84b8a3ca45/Makefile#L132-L133).

Just to be clear - the switch isn't necessary to fix the darwin build. It just occurred to me that there's some potential for a clean-up, repeating less of the Makefile in the Nix derivation, that's why I split them into two commits. :slightly_smiling_face:
