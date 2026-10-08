From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-build-sbf: init at 4.4.0
Date: Thu, 08 Oct 2026 11:53:40 +0000
Message-ID: <570340.c6059275756@nixpkgs.nixlore.dev>
In-Reply-To: <570340@nixpkgs.nixlore.dev>
References: <570340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570340#issuecomment-6059275756
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. Reworked the postFixup shell.

- Replaced the args[*] string scan with exact "${args[@]}" matching.
- Swapped the hand-rolled temp dir for mktemp -d.
- Documented why build-sbf/test-sbf is stripped, and fixed the edit not reaching the binary.
- Dropped --skip-tools-install: the symlink already makes upstream skip the download.
- Fixed two crashes from the previous revision: --force-tools-install / --install-only clap conflict, and duplicate --no-rustup-override.

Filing an upstream issue for an env override to the cache path, which would let this collapse to --set. Won't block the PR on it.
