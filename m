From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls_4: init at 4.1.0
Date: Thu, 07 May 2026 04:15:46 +0000
Message-ID: <509801.c4394125719@nixpkgs.nixlore.dev>
In-Reply-To: <509801@nixpkgs.nixlore.dev>
References: <509801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509801#issuecomment-4394125719
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding nixpkgs-vet here is fine, given the specific checks involved and that this isn't really a new package.

OK, is there anything that I need to do to override this, or do you just mean that this can be merged with that check failing?

> Normally we favor updating packages over adding new versioned attributes, but given that this blocks a fix for https://github.com/NixOS/nixpkgs/issues/517209 (remote code execution via local network without authentication, given default settings), that this is a major update to a package that is often depended on, and that we are in a breaking changes freeze now, I think adding a new attribute is probably the right call.

You mean moving `mbedtls` to `4.1.0` rather than adding a new package? I'm curious why `mbedtls_2` is around if that's the case. It seems like this is a major dependency to a lot of packages with a lot of breaking changes. If we weren't in a breaking changes freeze, we'd just break all those package builds until they upgraded their code to `>=4.0`?
