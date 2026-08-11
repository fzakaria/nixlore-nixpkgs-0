From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 22:24:40 +0000
Message-ID: <461073.rc3762162272@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3762162272
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udp514-journal.nix b/nixos/tests/udp514-journal.nix
> @@ -0,0 +1,18 @@
> [...]
> +  nodes.machine = {
> +    services.udp514-journal.enable = true;
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("udp514-journal.service");

I think it would be nice if we could expand this test to actually test the intended functionality. Let's say we make two nodes, one to just rsyslog some special string over to the other machine, and then have the other machine do `machine2.wait_until_succeeds("journalctl --grep <known-string>")`?
