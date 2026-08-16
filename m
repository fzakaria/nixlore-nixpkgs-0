From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 8.1.1 -> 9.0.0
Date: Sun, 16 Aug 2026 02:37:49 +0000
Message-ID: <485603.c5305364198@nixpkgs.nixlore.dev>
In-Reply-To: <485603@nixpkgs.nixlore.dev>
References: <485603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485603#issuecomment-5305364198
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the logs provided by nixpkgs-review-gha. The build error occurred because a failure happened while running rqbit’s Rust tests. The panic was located at:
```rust
let reader = tokio::net::TcpListener::bind((Ipv4Addr::LOCALHOST, 0))
.await
.unwrap();
```
An error occurred while calling `unwrap`: `Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }`. This seems to indicate that tokio is trying to listen on a local TCP port but does not have sufficient permissions. I noticed that macOS’s sandbox may disable all Internet access by default (including local loopback networking). Other packages in nixpkgs seem to address this by adding the `__darwinAllowLocalNetworking` field. Let me give that a try.
