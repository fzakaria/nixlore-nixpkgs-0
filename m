From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 04:22:07 +0000
Message-ID: <576950.c6332630437@nixpkgs.nixlore.dev>
In-Reply-To: <576950@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#issuecomment-6332630437
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With [ltratt/pizauth@7baf8ab](https://github.com/ltratt/pizauth/commit/7baf8abd94c66a102ad2a5e587b1e46dcf48ec5c) does it still use webpki or no?

No.

`ureq` still enables `webpki-roots` through its default features, so the roots remain embedded in the binary, even though pizauth’s HTTP requests explicitly use `PlatformVerifier`.
