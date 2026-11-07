From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LibreSSL: Remove unsupported 4.2, make 4.4 the new default
Date: Sat, 07 Nov 2026 15:06:17 +0000
Message-ID: <583359.c6708696761@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359#issuecomment-6708696761
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you also add an alias to pkgs/top-level/aliases.nix, as something like libressl_4_2 = throw

We haven't been doing this in the past, but sure I can add it, it's a nice convenience.

> for changing the default to 4.4: can you confirm that this is completely backwards compatible with 4.3?

I think it depends on what you mean with "backwards compatible" and which parts of LibreSSL you are talking about. Applications that compiled against LibreSSL 4.3's OpenSSL functions, they will still compile against 4.4. But e.g. this entry: _Use X25519MLKEM768 as the preferred group for TLSv1.3 connections in libtls._, I can imagine it causes some fallout in obscure cases.

(Edit: Though if there is a compatibility problem with 4.4 and an existing application, of course it's easy to switch it from `libressl` to `libressl_4_3`.)
