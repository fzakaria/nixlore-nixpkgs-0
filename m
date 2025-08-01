From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Fri, 01 Aug 2025 15:39:20 +0000
Message-ID: <428442.c3144992817@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3144992817
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worth escalating the problem to upstream to see if they're seeing the same with the tests.

The problem is Unix domain socket length in the Nix build environment. The limit is 108 characters; note the paths above are at that length. We might be able to do something hacky, but I'm not going to spend the time personally when we could just turn the test off on Darwin.
