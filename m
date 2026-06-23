From: "SMC17" <SMC17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ydotool: autoload uinput kernel module
Date: Tue, 23 Jun 2026 00:15:33 +0000
Message-ID: <522053.c4774318030@nixpkgs.nixlore.dev>
In-Reply-To: <522053@nixpkgs.nixlore.dev>
References: <522053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522053#issuecomment-4774318030
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been approved (thanks @quantenzitrone) and stable for a few weeks now. It's a minimal fix so `ydotoold` can open `/dev/uinput`: the service runs with `ProtectKernelModules=true`, so without the module loaded every `ExecStart` fails with `open(/dev/uinput): No such file or directory`. It uses the canonical `hardware.uinput.enable` idiom (per @bokicoder's suggestion), matching the other `/dev/uinput` consumers (keyd, kanata, kmonad, etc.). Could a committer take a look for merge? Happy to rebase on master if that helps.
