From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: fix dataDir option not being used
Date: Mon, 11 May 2026 04:50:06 +0000
Message-ID: <446122.c4417680302@nixpkgs.nixlore.dev>
In-Reply-To: <446122@nixpkgs.nixlore.dev>
References: <446122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446122#issuecomment-4417680302
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as a non-fix that would regress the existing implementation for `dataDir`.

The hardcoded `-data=/var/lib/prowlarr` in `ExecStart` is intentional. When using `DynamicUser=`, that is the `StateDirectory` as viewed from inside the service's namespace. The current module already routes `cfg.dataDir` into that path via a `systemd.mounts` bind onto `/var/lib/private/prowlarr` (the on-disk `StateDirectory`).

The `customDataDir` subtest in `nixos/tests/prowlarr.nix` already verifies this exact scenario. It passes on master. On the other hand, building this PR's diff locally and running the test hangs because prowlarr aborts on startup:

```
[Info] AppFolderInfo: Data directory is being overridden to [/srv/prowlarr]
[Trace] DiskProviderBase: Directory '/srv/prowlarr' isn't writable. Read-only file system : '/srv/prowlarr/prowlarr_write_test.txt'
[Fatal] ProwlarrStartupException: AppFolder /srv/prowlarr is not writable
```

cc @pizzapim @nyanloutre @NyCodeGHG
