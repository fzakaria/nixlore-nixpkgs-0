From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yopass: init service
Date: Sat, 31 Oct 2026 15:10:13 +0000
Message-ID: <557242.c6545185683@nixpkgs.nixlore.dev>
In-Reply-To: <557242@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242#issuecomment-6545185683
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the rework. The freeform `settings` approach looks good.

Ran the NixOS tests at 8665732737542024f808e046eedfaebce145760f on x86_64-linux:

- `nixosTests.yopass.memcached`: passed
- `nixosTests.yopass.redis`: passed

Remaining points, none blocking:

- With `FILE_STORE = "disk"`, upstream's `FILE_STORE_PATH` default is `/tmp/yopass-files`, which sits on the unit's `PrivateTmp`, so uploaded files are lost on every restart. Suggest `settings.FILE_STORE_PATH = lib.mkDefault "/var/lib/yopass/files";` (it's under `StateDirectory` already).
- A `FILE_STORE_PATH` outside `/var/lib/yopass` can't be written because of `ProtectSystem = "strict"`. Either add it to `ReadWritePaths` or document it.
- Unset, yopass listens on `0.0.0.0`. Consider `settings.ADDRESS = lib.mkDefault "127.0.0.1";` since it usually runs behind a reverse proxy.
- `DynamicUser = true;` could replace the `user`/`group` options and the static user. `StateDirectory` already handles the directory.
- Nit: `settings` can be a plain `attrsOf …` instead of a submodule with only a `freeformType`. Also consider dropping `float` (`toString 1.5` gives `"1.500000"`) and `path` from the allowed types.
- Nit: add `passthru.tests = { inherit (nixosTests) yopass; };` to the package.
