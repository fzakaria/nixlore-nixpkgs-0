From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 00:31:05 +0000
Message-ID: <535733.c4814338775@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814338775
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akinomyoga I tested both patches independently.

The issue reproduces only when both patches are applied. Keyboard input works if either `fix-cache-invalidation.patch` or `skip-readonly-runtime-dir.patch` is removed.

Also, in the reproducing container, `_ble_base_run` is `/tmp/blesh/0`, so the install-base runtime fallback changed by `skip-readonly-runtime-dir.patch` does not seem to be used.
