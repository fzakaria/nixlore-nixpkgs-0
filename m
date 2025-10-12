From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 12 Oct 2025 00:29:17 +0000
Message-ID: <448921.c3393767860@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3393767860
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing /var/lib/acme/.lego/ymstnt.com and restarting the renewal service fixed the issue. Can this folder be regenerated on every renewal attempt or is that a bad idea? Perhaps at least a tip could be added to the error message that instructs deleting this directory?

We kind of do have instructions to that effect today in the NixOS Manual, under "[Regenerating Certificates](https://nixos.org/manual/nixos/stable/#module-security-acme-regenerate)". It is a bad idea to remove it, yes. Renewal is attempted once per day, and if those files are not present it will effectively request a new certificate every day.

The ACME module takes great care to ensure that different configurations do not mix certificate state. Changing the server URL will result in two different folders being created under `/var/lib/acme/.lego/$domain/`, one for each configuration. A similar thing happens in `/var/lib/acme/.lego/accounts`. When invoked, lego (the cert management tool used in the ACME module) will have no awareness of the other configuration.

When you switched back to the LetsEncrypt server, whether the certificate was valid or not, should not have resulted in any errors. To me, this feels like a potential bug in lego rather than the ACME module in NixOS, but I'm not sure how we could make a good reproducer for this. From some light searching online, this is perhaps a problem in how the ARI is handled.

The fact that this broke after a system update is quite concerning. If deleting the domain state directory was insufficient, this could only mean a problem with the account data for that server in `/var/lib/acme/.lego/accounts`. I would need to see a full set of ACME logs from the post-update run to diagnose further.
