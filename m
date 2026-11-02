From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perry: init at 0.5.1664
Date: Mon, 02 Nov 2026 11:21:36 +0000
Message-ID: <581982.rc4441757248@nixpkgs.nixlore.dev>
In-Reply-To: <581982.rc4438773359@nixpkgs.nixlore.dev>
References: <581982@nixpkgs.nixlore.dev> <581982.rc4438773359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581982#discussion_r4441757248
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perry/package.nix b/pkgs/by-name/pe/perry/package.nix

This generates the `.gc-effects` sidecars that perry requires next to each
`libperry_*.a` runtime archive. Perry checks the archive's sha256 against its
sidecar. Without a matching one it falls back to treating every runtime call as
a GC safepoint that can throw (correct but slower code) and prints a warning.
[Upstream's Dockerfile](https://github.com/PerryTS/perry/blob/main/Dockerfile#L44C1-L44C55) and release workflow run this same script after building
the archives, and it's the only way sidecars are produced.

You're right that it compiles something: unless `GC_EFFECTS_BIN` is set, the
script runs `cargo run --release -p perry-gc-effects`, which builds upstream's
analyzer and runs it over the archives. I'll add a comment above `postBuild` that mentions this.
