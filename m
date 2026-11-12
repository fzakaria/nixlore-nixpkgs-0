From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 17:54:28 +0000
Message-ID: <586055.c6831560655@nixpkgs.nixlore.dev>
In-Reply-To: <586055@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#issuecomment-6831560655
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review.

- One package: `pkgs/by-name/vo/voiceio/package.nix`, plus the maintainer entry in `maintainers/maintainer-list.nix`.
- Version 1.18.3 (current release). The `fetchFromGitHub` hash was verified three ways: `nix-prefetch-url --unpack` (SRI `sha256-rF4dwyC+yYjwza9+lvMHqXxj/GlXLVnUbGpPpE1n3+A=`), an independent from-scratch NAR serializer validated against the known `ripgrep` hash, and Nix accepting it while building the source derivation.
- `finalAttrs` pattern, real maintainer, licence note covering the bundled Silero VAD model and the runtime-downloaded Whisper/Parakeet weights.
- Eval and lint checks pass; the package evaluates in a full nixpkgs checkout.

Note this is based on master and is a single logical package addition. Happy to rebase or adjust if a maintainer prefers a different shape.
