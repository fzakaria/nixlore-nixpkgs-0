From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 04 Aug 2026 20:51:56 +0000
Message-ID: <549249.c5184482847@nixpkgs.nixlore.dev>
In-Reply-To: <549249@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#issuecomment-5184482847
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review

**Workflow:** https://github.com/lucasew/nixcfg/actions/runs/30948093149  
**Commit:** `1242dd769c874e8279ae582e235bca001c87d8b7`

### `x86_64-linux`
- :white_check_mark: **qauld** built
- :x: **qaul** failed

### `aarch64-linux`
- :white_check_mark: **qauld** built
- :x: **qaul** failed

### `qaul` failure

```
ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory
```

`build-dart-application` does `ln -sf "$pubspecLockFilePath" pubspec.lock` via `passAsFile`. With `__structuredAttrs = true` that path is empty, so configure dies. Follow-up: write the lock from the vendored JSON in `preConfigure` (replaces the broken default `ln`).
