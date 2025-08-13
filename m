From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go,buildGoModule: 1.24 -> 1.25; go_1_23,buildGo123Module: remove
Date: Wed, 13 Aug 2025 13:29:13 +0000
Message-ID: <433348.c3183933222@nixpkgs.nixlore.dev>
In-Reply-To: <433348@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348#issuecomment-3183933222
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I worry etcd will be (continuously) one release delayed than the expectation here.

I don't think we should block on that. Go's toolchain support policy and release schedule is pretty clear. If the upstream etcd maintainers can't manage to keep up with it but rely on Go internals, it can't be helped. Maybe we can add a `etcd-bin` package if we can't get it build downstream with a supported Go toolchain.

Edit:

According to their own maintenance policy, etcd should use a supported Go version at any time: 

> Stable etcd release branches will be maintained to stay on the latest patch release of a supported Go version. Upgrading minor versions will be completed before the minor version in use currently is no longer supported. Refer to the [Go release policy](https://go.dev/doc/devel/release).

from https://github.com/etcd-io/etcd/blob/main/Documentation/contributor-guide/dependency_management.md#golang-versions
