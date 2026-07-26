From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd*: update
Date: Sun, 26 Jul 2026 13:06:36 +0000
Message-ID: <545040.c5083599769@nixpkgs.nixlore.dev>
In-Reply-To: <545040@nixpkgs.nixlore.dev>
References: <545040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545040#issuecomment-5083599769
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugged this with Claude; looks like it's a flaky test failure caused by Nix's inability to sandbox on Darwin the way it does on Linux. I re-ran the same `etcd_3_5` derivation by itself and it succeeded (so I updated my comment above accordingly).

It's been around for a while (since etcd-io/etcd#12140); specifically, the issue is:

- [`TestEnableAuth` calls `NewConfig`](https://github.com/etcd-io/etcd/blob/v3.5.33/server/embed/auth_test.go#L26-L34)
- [`NewConfig` uses `DefaultListenPeerURLs`](https://github.com/etcd-io/etcd/blob/v3.5.33/server/embed/config.go#L460-L461)
- [`DefaultListenPeerURLs` hardcodes `http://localhost:2380`](https://github.com/etcd-io/etcd/blob/v3.5.33/server/embed/config.go#L66)

In contrast, the more robust pattern used by other tests is [`newEmbedURLs`](https://github.com/etcd-io/etcd/blob/v3.5.33/server/embed/serve_test.go#L38-L42) which [doesn't use a fixed port](https://github.com/etcd-io/etcd/blob/v3.5.33/server/embed/serve_test.go#L56-L63).
