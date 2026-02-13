From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 21:52:18 +0000
Message-ID: <484447.c3899703738@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#issuecomment-3899703738
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mana-byte Addressed all the latest review comments:

- **Removed `writableTmpDirAsHomeHook`** — it didn't fix any test failures, removed from both inputs and `nativeCheckInputs`.
- **Switched to `enabledTestPaths`** instead of passing `"test/"` in `pytestFlagsArray`.
- **Switched to `disabledTests`** instead of `--deselect` flags in `pytestFlagsArray`.
- **cmake/ninja in `nativeBuildInputs`** — these are needed because the `preBuild` phase runs cmake to compile the C++ engine (the Python API is just bindings around the native library). Added a comment in the nix expression explaining this.

Build passes and all 36 enabled tests pass.
