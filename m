From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] udp514-journal: new package and module
Date: Sun, 23 Aug 2026 12:13:59 +0000
Message-ID: <555498.rc3838468199@nixpkgs.nixlore.dev>
In-Reply-To: <555498.patch.cb5c0c222197@nixpkgs.nixlore.dev>
References: <555498@nixpkgs.nixlore.dev> <555498.patch.cb5c0c222197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555498#discussion_r3838468199
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udp514-journal.nix b/nixos/tests/udp514-journal.nix
> @@ -0,0 +1,26 @@
> [...]
> +    start_all()
> +
> +    machine.wait_for_unit("udp514-journal.socket");
> +
> +    # send a test log entry via UDP, RFC 5424 format
> +    machine.execute('echo "<34>1 2026-08-01T00:24:15.123+01:00 router01 - testing" | nc -w1 -u localhost 514')
> +
> +    machine.wait_until_succeeds('journalctl -u udp514-journal --grep "router01 - testing"', timeout = datetime.timedelta(seconds=60))

Test doesn't pass because 26.05 is using raw ints for the timeout argument.
