From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 30 Jun 2026 23:06:29 +0000
Message-ID: <537108.c4848629419@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-4848629419
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few ones from [nix-init's list](https://github.com/nix-community/nix-init/blob/54326f98105207f7a2ec4597e8b6fee40413a4eb/src/lang/rust/deps.rs)

- `LIBGIT2_NO_VENDOR` from `libgit2-sys`
- `SODIUM_USE_PKG_CONFIG` from `libsodium-sys` and `libsodium-sys-stable`
- `RUSTONIG_SYSTEM_LIBONIG` from `onig_sys`

this is gonna break a lot of things, we should probably check the lock files (or let cargo resolve the features to reduce false positives) and add the missing dependencies automatically, which should cover most of the use cases
