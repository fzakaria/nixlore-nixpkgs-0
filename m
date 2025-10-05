From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add dhcp test for ifstate
Date: Sun, 05 Oct 2025 14:19:25 +0000
Message-ID: <448268.c3369090538@nixpkgs.nixlore.dev>
In-Reply-To: <448268@nixpkgs.nixlore.dev>
References: <448268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448268#issuecomment-3369090538
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ifstate author, explained to me that the script runs a DHCP client on an interface, similar to how ifupdown works, but a proper systemd wrapper is still missing.

The package maintainer, questioned the purpose of this test, arguing it only verifies that ifstate executes commands and doesn’t test nixpkgs or module logic.

In my opinion this test could catch regressions if busybox’s udhcpc broke, which currently would go unnoticed.
