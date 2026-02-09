From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (S-T)
Date: Mon, 09 Feb 2026 20:42:09 +0000
Message-ID: <488549.c3873741540@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549#issuecomment-3873741540
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why the darwin rebuild is much higher, I can't easily test it.

I think because of the `wx` packages: it's one of the rare cases where `optionalString` has been changed into `optionalAttrs` with `!stdenv.hostPlatform.isDarwin` as a condition: so it's no rebuild for Linux, but Darwin will see a change from an empty string to `null`. Unfortunately I can't test it either.

Also took the rebase opportunity to an additional tweak to `snapcast` to use `optionalAttrs`.
