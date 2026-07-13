From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime4: plugin_host-3.8 crash
Date: Mon, 13 Jul 2026 13:16:50 +0000
Message-ID: <541440.c4958357978@nixpkgs.nixlore.dev>
In-Reply-To: <541440@nixpkgs.nixlore.dev>
References: <541440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541440#issuecomment-4958357978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is [expected](https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4702340245), `plugin_host-3.8` does not work without `openssl_1_1`, which is why we marked the stable version as broken.

You have the following options:

- Switch to `sublime4-dev`.
- Use `sublime4` from older Nixpkgs revision.
- Continue using broken version until stable is bumped to ≥ 4205, which [switches to `plugin_host-3.14`](https://www.sublimetext.com/blog/articles/sublime-text-4200).
- Re-add `openssl_1_1` to rpath in an override as https://github.com/Rayzeq/nixos-config/commit/50d1e16b379d31a8ffac8a8d1e414819a9bece6e does. But `openssl_1_1` will likely be removed soon as per https://github.com/NixOS/nixpkgs/issues/269713 so that will not help you for long.
