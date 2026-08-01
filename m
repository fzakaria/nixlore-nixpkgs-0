From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 01 Aug 2026 15:19:07 +0000
Message-ID: <541813.c5152043389@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5152043389
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth here's my understanding after looking into it more:

1. The `vendorHash` for the go modules was computed already earlier, so modifying the installPhase didn't cause the go mod to rebuild [should it have? is this a false assumption?].
2. The `install-hook.sh` was in the `nativeBuildInputs` for `buildGoModule`, `buildGoModule` has 2 install phases.
  - The go mod [install phase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L174-L175)
  - The go [install phase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L386-L387).
3. In my testing, I was able to see that the `install-hook.sh` that I had injected via `nativeBuildInputs` was used for `go mod`'s installPhase first then the regular go install phase. This makes sense to me since they both use the bash function `installPhase` and share the `nativeBuildInputs`.
4. I switched to a computer that had never build this branch before and could not build the go mod for any of the go plugins further advancing this theory.

Does this sound right? I honestly would've expected the nativeBuildInputs changing to cause the derivation for the go mod inputs to build but that's not what I'm seeing.
