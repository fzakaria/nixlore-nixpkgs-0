From: "mvysny" <mvysny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups: unable to print after upgrade to 25.11, "A TLS fatal alert has been received"
Date: Sat, 22 Aug 2026 15:45:57 +0000
Message-ID: <467175.c5381239441@nixpkgs.nixlore.dev>
In-Reply-To: <467175@nixpkgs.nixlore.dev>
References: <467175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467175#issuecomment-5381239441
X-GitHub-Login: mvysny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your guess about [#1105](https://github.com/OpenPrinting/cups/pull/1105) is right. Since 2.4.12 CUPS prefixes its GnuTLS priority string with `@SYSTEM,`, which doesn't resolve unless the GnuTLS config defines `[priorities] SYSTEM` (Fedora gets one from crypto-policies; Debian/Ubuntu/NixOS don't). CUPS discards the resulting error, so *all* `SSLOptions` are silently dropped and TLS 1.3 stays on. Filed upstream: OpenPrinting/cups#1677.

Workaround in `client.conf`:

```
SSLOptions NoSystem MinTLS1.2 MaxTLS1.2
```

`NoSystem` is the important part — without it the rest of the line is thrown away.
