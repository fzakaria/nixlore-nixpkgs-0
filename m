From: "kafu-densha" <kafu-densha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: build with openssl
Date: Wed, 09 Dec 2026 22:21:22 +0000
Message-ID: <599589.c7567715723@nixpkgs.nixlore.dev>
In-Reply-To: <599589@nixpkgs.nixlore.dev>
References: <599589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599589#issuecomment-7567715723
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when testing this pr using firefox on a client printing to a remote cups server (/etc/cups/client.conf), firefox seems to hang and no print is sent. when using the system dialog there is no hang but still no print received on the server. I don't see any logs indicating what would be going on, but I'm going to investigate a bit more.

I've tried these combos with these results:
cups 2.4.20 w/ gnutls (current nixpkgs package) -> works fine
cups 2.4.20 w/ openssl (current package with this pr added) -> broken
cups 2.4.21 w/ gnutls (update from #599600) -> works fine
cups 2.4.21 w/ openssl -> broken

I have deployed this pr and #599600 together live in a lab environment where each computer has its own local cups and prints to a queue on the remote cups server and that seems to work fine, but I'm not really sure what's different. I'll do some more testing
