From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.6.0 -> 5.6.1
Date: Mon, 05 Oct 2026 21:08:45 +0000
Message-ID: <558358.c6002959719@nixpkgs.nixlore.dev>
In-Reply-To: <558358@nixpkgs.nixlore.dev>
References: <558358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558358#issuecomment-6002959719
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, this is quite weird: Apparently Darktable is somehow stuck in version check phase on `aarch64-darwin`. So most likely something is causing Darktable to hang during startup when the builder tries to run `darktable --version`.

This happens on `master` too. I tried disabling the installCheckPhase and running `darktable --version` myself on the community builder. I found that this results in a hang on `master` too.

I don't know how Hydra [is passing](https://hydra.nixos.org/build/347098226), then. (Maybe something related to a graphical environment?) In any event `darktable-cli --version` works fine, so probably can just set `versionCheckProgram = "darktable-cli";` (assuming that's acceptable in terms of still checking what needs to be checked).
