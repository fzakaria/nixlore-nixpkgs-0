From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_k3s_1.33.5+k3s1_=E2=86=92_v1.34.1+k3s1?=
Date: Mon, 13 Oct 2025 11:15:37 +0000
Message-ID: <451272.c3397070086@nixpkgs.nixlore.dev>
In-Reply-To: <451272@nixpkgs.nixlore.dev>
References: <451272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451272#issuecomment-3397070086
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that k3s now pins the `opencontainers/runc` version in `go.mod` without really depending on it. In combination with vendored dependencies this confuses go enough to let a build script fail. Unfortunately, https://github.com/k3s-io/k3s/issues/12992 doesn't fix the problem (which I thought initially) but only lets the build fail with another error.

I will try to look into this the next days but for now I don't see a good solution
