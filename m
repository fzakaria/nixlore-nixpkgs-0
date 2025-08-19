From: "xavwe" <xavwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 07:13:57 +0000
Message-ID: <434862.c3199518878@nixpkgs.nixlore.dev>
In-Reply-To: <434862@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#issuecomment-3199518878
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the trouble and thank you very much!

I already tried it before with the Cargo.lock itself but I always got the same error. I also get it now...

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/024mpahabr0jmj25livg05q9zxfxcp0d-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
/nix/store/3y665d2l6l3bp6apj012awks60wsx42i-diffutils-3.12/bin/diff: /build/source/Cargo.lock: No such file or directory
ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source/Cargo.lock
Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
```

That is why I used `cargoPatches` before.
Do I have to do something like [this](https://discourse.nixos.org/t/build-a-pckg-of-a-rust-app-without-cargo-lock/46957/3)?

---

Edit: I fixed the problem...
