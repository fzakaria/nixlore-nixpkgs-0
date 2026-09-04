From: "bradfitz" <bradfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.0 -> 1.27.1
Date: Fri, 04 Sep 2026 03:25:09 +0000
Message-ID: <559618.c5535214859@nixpkgs.nixlore.dev>
In-Reply-To: <559618@nixpkgs.nixlore.dev>
References: <559618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559618#issuecomment-5535214859
X-GitHub-Login: bradfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8, you got more logs? wandb-core 0.29.0 built with Go 1.27.1 here and passes tests. That seems to be the only thing needed by that Python universe.

All six of these built and passed locally too on amd64:

go-arch-lint
gogcli
golangci-lint
golangci-lint-langserver
gopls
govulncheck

These also pass their tests: golangci-lint, dnscontrol, gogcli, go-arch-lint, pocket-id, evcc, ktailctl

moor failed once on TestPauseAfterNLines_Polling, but that was a flake, and it passed on a re-run.

wandb fails because its torch/torchvision Python dependencies fail to build, but that's unchanged from master.

I think this is fine to merge?
