From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Sun, 14 Sep 2025 23:58:12 +0000
Message-ID: <442969.rc2347658132@nixpkgs.nixlore.dev>
In-Reply-To: <442969.patch.192caeb4d0b3@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.patch.192caeb4d0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2347658132
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix

Maybe you just want:

```nix
  patches =
    (lib.optional enableSigbusFix ./sigbus_fix.patch)
    # stackoverflow tests fail on Rosetta, preventing Hydra from building x86_64-darwin binaries
    ++ (lib.optional (
      stdenv.buildPlatform.system == "aarch64-darwin" && stdenv.hostPlatform.system == "x86_64-darwin"
    ) ./disable-stackoverflow-tests.patch);
```
