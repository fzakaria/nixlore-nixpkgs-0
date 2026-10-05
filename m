From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Mon, 05 Oct 2026 15:36:50 +0000
Message-ID: <570550.c5997758863@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-5997758863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luaossl` clearly seem to be false-positives.  There is `$out/lib/lua/*/_openssl.so` but that's just a binding to Lua which links to the real libssl.so + libcrypto.so (you can check that via `ldd $out/lib/lua/*/_openssl.so`).
