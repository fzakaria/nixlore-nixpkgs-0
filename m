From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2026-111943 | eMudhra Intermediate CA Compromise tracking issue
Date: Sun, 01 Nov 2026 20:07:17 +0000
Message-ID: <576485.c6563208550@nixpkgs.nixlore.dev>
In-Reply-To: <576485@nixpkgs.nixlore.dev>
References: <576485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6563208550
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround from the issue description **broke automatic security updates** with `system.autoUpgrade`:

> `security.pki.caCertificateBlacklist = [`

because `caCertificateBlacklist` hard-errors with `Certs in blocklist but not in cert store: {'emSign ECC Root CA - G3'}` after the actual fix landed:

* https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-6563179501

This is a mega-footgun.
