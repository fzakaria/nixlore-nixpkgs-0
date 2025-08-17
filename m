From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Sun, 17 Aug 2025 21:20:09 +0000
Message-ID: <433603.c3194658647@nixpkgs.nixlore.dev>
In-Reply-To: <433603@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#issuecomment-3194658647
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what's happening is, that the value for `separateDebugInfo'` is different and used for all the conditionals in that file - but the raw value of `separateDebugInfo` is still passed on to the builder.

you're totally right (and i think that's actually a mistake on `stdenv.mkDerivation`'s part -- but that's a separate issue/PR). for now i've added the `stdenv.hostPlatform.isLinux` check back in and confirmed that the hashes are unchanged for darwin (via `--argstr system aarch64-darwin`).
