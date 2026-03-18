From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 12:16:09 +0000
Message-ID: <500271.c4082086623@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4082086623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you test if Mail.app works if you change `keyType` to e.g. `ec256` or `ec384`? I wonder if this is because the key material dictates what cipher suites (authentication methods) are actually available.

Edit: You explicitly force rsa4096 as keyType, so this theory is very likely. The ACME module has defaulted to ec384 and then ec256 for years now.
