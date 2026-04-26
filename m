From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix testing compilation and darwin issues
Date: Sun, 26 Apr 2026 01:32:02 +0000
Message-ID: <513197.c4320999578@nixpkgs.nixlore.dev>
In-Reply-To: <513197@nixpkgs.nixlore.dev>
References: <513197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513197#issuecomment-4320999578
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. __darwinAllowLocalNetworking = true;

I tried it but I am still getting:
```log
beszel> panic: runtime error: invalid memory address or nil pointer dereference
beszel> [signal SIGSEGV: segmentation violation code=0x2 addr=0xb0 pc=0x1007db5b0]
beszel>
beszel> goroutine 39250 [running]:
beszel> github.com/pocketbase/pocketbase/core.(*BaseApp).RecordQuery(0x4e4027620708, {0x101dbdee0?, 0x4e40278c6908?})
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:38 +0x70
beszel> github.com/pocketbase/pocketbase/core.(*BaseApp).FindRecordById(0x4e4027620708, {0x101c335e0?, 0x101df26b0?}, {0x4e40276241f0, 0xf}, {0x0, 0x0, 0x1009662e8?})
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:223 +0x78
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).getRecord(0x4e4027998a80, {0x101e22aa8?, 0x4e4027996000?})
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/internal/hub/systems/system.go:348 +0x50
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).setDown(0x4e4027998a80, {0x101df9e00, 0x4e4027573ae0})
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/internal/hub/systems/system.go:373 +0xc4
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).StartUpdater(0x4e4027998a80)
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/internal/hub/systems/system.go:89 +0xc4
beszel> created by github.com/henrygd/beszel/internal/hub/systems.(*SystemManager).AddSystem in goroutine 38496
beszel>         /nix/var/nix/builds/nix-11741-2322230898/source/internal/hub/systems/system_manager.go:255 +0x17c
beszel> FAIL    github.com/henrygd/beszel/internal/alerts       68.499s
beszel> FAIL
```

But it seems like the problem does appear upstream and should be fixed with this PR: https://github.com/henrygd/beszel/pull/1951
