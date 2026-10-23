From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Fri, 23 Oct 2026 22:13:53 +0000
Message-ID: <577804.c6375792228@nixpkgs.nixlore.dev>
In-Reply-To: <577804@nixpkgs.nixlore.dev>
References: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804#issuecomment-6375792228
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I symlink `ca-no-trust-rules-bundle.crt` instead of `ca-bundle.crt`? The former [omits the `-----BEGIN TRUSTED CERTIFICATE-----` sections](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix#L34). Most software can read the latter just fine, and other maintainers have preferred using those, but I'm delegating to maintainer taste here; if you think it's more important to be faithful to upstream, I'll switch em.
