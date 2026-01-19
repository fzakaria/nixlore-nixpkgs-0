From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: set CGO_ENABLED=0
Date: Mon, 19 Jan 2026 21:42:41 +0000
Message-ID: <481234.c3770214984@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234#issuecomment-3770214984
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On most non‑Darwin platforms, local DNS uses `resolv.conf` or `systemd‑resolved` and does not depend on CGO;

I thought go only used resolv.conf, and required cgo thus glibc and nss to make use of resolved directly (without stub resolver)? 

Anyway I don't see the benefit of disabling cgo, we don't support copying stuff out of nix store and run them as standalone binaries, and if users really want this, they can use the upstream builds.
