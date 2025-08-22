From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-maven-package: unable to find valid certification path
Date: Fri, 22 Aug 2025 04:45:48 +0000
Message-ID: <435467.c3213020023@nixpkgs.nixlore.dev>
In-Reply-To: <435467@nixpkgs.nixlore.dev>
References: <435467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435467#issuecomment-3213020023
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more tinkering...  I didn't realize that on a stock x86_64 NixOS system `NIX_SSL_CERT_FILE` is not set, if I `unset NIX_SSL_CERT_FILE` we fail the `on the fly` conditional and my build completes successfully.

This check could be added to verify that NIX_SSL_CERT_FILE is the stock system CA truststore to exclude this particular scenario:
```sh
[ "$(readlink -f /etc/ssl/certs/ca-bundle.crt)" != "$(readlink -f "${NIX_SSL_CERT_FILE:-}")" ] &&
```

What is odd though, is even if that block runs, it should create a working truststore since the system CA certs have all the same DigiCert CAs that allow curl and other applications to trust them.  Wonder why that's not happening in this case?
