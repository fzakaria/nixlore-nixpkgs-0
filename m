From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: compiling libblkid-rs for tratisd failed
Date: Mon, 26 Jan 2026 16:19:30 +0000
Message-ID: <484063.c3800452931@nixpkgs.nixlore.dev>
In-Reply-To: <484063@nixpkgs.nixlore.dev>
References: <484063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484063#issuecomment-3800452931
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not with `blivet-gui`, but rather one of its dependencies, `stratisd`.

Looks like `stratisd` is failing to build because, after a Rust version bump, the linter is now no longer passing.

The issue was fixed upstream: https://github.com/stratis-storage/stratisd/pull/3942

However, there is no tag yet. nixpkgs needs to vendor that patch or use an older Rust toolchain to build stratisd.

@NickCao
