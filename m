From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jsonschema-rs: 0.39.0 -> 0.46.5
Date: Fri, 22 May 2026 11:00:57 +0000
Message-ID: <522966.c4518070915@nixpkgs.nixlore.dev>
In-Reply-To: <522966@nixpkgs.nixlore.dev>
References: <522966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522966#issuecomment-4518070915
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied the `SSL_CERT_FILE` `preCheck` as suggested, thanks.

darwin wasn't affected because `reqwest` uses `Security.framework` (Keychain) there. On linux it falls back to rustls/openssl, which need `SSL_CERT_FILE` in the Nix sandbox.

Left it unconditional (matching `pyreqwest`), no-op on darwin. 519 passed, 1 xfailed locally on aarch64-darwin.
