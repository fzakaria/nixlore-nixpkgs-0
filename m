From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 19:54:20 +0000
Message-ID: <551948.rc3778643618@nixpkgs.nixlore.dev>
In-Reply-To: <551948.rc3772504803@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev> <551948.rc3772504803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#discussion_r3778643618
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix

It turns out that the failing test was not supposed to run in a CI environment, due to high time-sensitivity.
The code checks for the presence of the `CI` env var. I’ve replicated that behaviour, with a toggle, in case the user might want to build locally, not missing a test:

> * Upstream adjusts the test suite with longer timeouts[^1] and excluding a time-sensitive test (`TestAcceptLoopParallelism`[^2]) when running in CI, which it detects by checking the environment for the presence of the CI environment variable. Parameterize this via ciMode attr, which the
caller can override if they wish to build and run the tests locally.

[^1]: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/grpc/dialer_test.go#L128-L130

[^2]: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/snet/squic/net_test.go#L43-L46

Testing the changes right now.
