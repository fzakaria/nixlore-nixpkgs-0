From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Mon, 17 Aug 2026 19:13:38 +0000
Message-ID: <461073.rc3798117574@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc3790800213@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc3790800213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3798117574
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udp514-journal.nix b/nixos/tests/udp514-journal.nix
> @@ -0,0 +1,26 @@
> [...]
> +    start_all()
> +
> +    machine.wait_for_unit("udp514-journal.service");
> +
> +    # send a test log entry via UDP, RFC 5424 format
> +    machine.execute('echo "<34>1 2026-08-01T00:24:15.123+01:00 router01 - testing" | nc -w1 -u localhost 514')
> +
> +    machine.wait_until_succeeds('journalctl -u udp514-journal --grep "router01 - testing"', timeout = datetime.timedelta(seconds=30))

I think this one's fine to keep.
E.g. the test at this point already started up the VM, waited (with no explicit timeout) for the service to start and sent a message. So by this point it just checks whether message was received & forwarded to the log.
Not specifying the timeout defaults to something quite ridiculous, like 24 hours.

So if the app ever breaks (for example starts crashing), not having the timeout will turn the failing test into basically DOS attack on the integration test infra.
