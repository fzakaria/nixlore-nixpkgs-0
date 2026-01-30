From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Fri, 30 Jan 2026 04:29:48 +0000
Message-ID: <483705.c3821749851@nixpkgs.nixlore.dev>
In-Reply-To: <483705@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#issuecomment-3821749851
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One important detail: `rama-boring-sys` vendors its **own patched BoringSSL** and generates bindings from that exact source:

* Vendored crate: [https://github.com/plabayo/rama-boring/tree/master/boring-sys](https://github.com/plabayo/rama-boring/tree/master/boring-sys)
* Forked BoringSSL: [https://github.com/plabayo/rama-boringssl/tree/79048f1f1d8e6b7f9ca59b95c24486c8149122a4](https://github.com/plabayo/rama-boringssl/tree/79048f1f1d8e6b7f9ca59b95c24486c8149122a4)

Because of this, pointing it to nixpkgs’ `boringssl` (or a wrapper) leads to header/ABI mismatches, which explains the missing symbols and FFI errors.

So this isn’t something that can be reliably fixed in nixpkgs by swapping BoringSSL — it needs to be addressed upstream in `rama-boring-sys` / `rama-tls-boring`.
