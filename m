From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.pandoc: build failure on sandboxed `aarch64-darwin`
Date: Mon, 30 Nov 2026 06:16:05 +0000
Message-ID: <595355.c7270472754@nixpkgs.nixlore.dev>
In-Reply-To: <595355@nixpkgs.nixlore.dev>
References: <595355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595355#issuecomment-7270472754
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC this is coming from [a call to `getSystemCertificateStore`][1]. crypton-x509-system implements this on Darwin [by first checking the `SSL_CERT_DIR` and `SSL_CERT_FILE` environment variables; if these are not present, it falls back to invoking `security find-security -pa`][2]. Pandoc's command tests hit the fallback path [as they run with a minimal set of environment variables][3], which does not include `SSL_CERT_FILE`. Our crypton-x509-system patch replaced `security` with `/usr/bin/security`, so this fails in the sandbox. Unfortunately `__propagatedImpureHostDeps` won't help here as [Nix & Lix do not allow paths under `/usr/bin` to be added][4] (at least by default).

However, [crypton-x509-system was recently updated to stop invoking the `security` process altogether][5], so this might go away after we update the package.

[1]: https://github.com/jgm/pandoc/blob/ff92031f6bd244d30c7287f3208f155dcca28eb1/src/Text/Pandoc/Class/IO/HTTP.hs#L62
[2]: https://github.com/kazu-yamamoto/crypton-certificate/blob/4ef69a90b8bf3edad2b4f4192757969a2c1b2bea/crypton-x509-system/System/X509/MacOS.hs#L24
[3]: https://github.com/jgm/pandoc/blob/ff92031f6bd244d30c7287f3208f155dcca28eb1/test/Tests/Helpers.hs#L87
[4]: https://github.com/NixOS/nix/blob/db565067731f12222be32699b46450c43d104cf6/src/libstore/globals.cc#L108
[5]: https://github.com/kazu-yamamoto/crypton-certificate/pull/37
