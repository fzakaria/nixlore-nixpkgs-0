From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.14.4 -> 8.14.6, 9.8.0 -> 9.8.2
Date: Sun, 25 Oct 2026 10:44:14 +0000
Message-ID: <577697.c6396650753@nixpkgs.nixlore.dev>
In-Reply-To: <577697@nixpkgs.nixlore.dev>
References: <577697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577697#issuecomment-6396650753
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin packages all fail due to sandbox changes which prevent the Gradle client from connecting to the daemon. It's not possible to run Gradle without a client/daemon. Even when specifying `--no-daemon` it will spawn a single use daemon.

The two packages that fail on aarch64-linux also fail on master. The root cause is that the dependency FOD seems to be missing some ARM dependencies. This is unrelated to the Gradle update.
