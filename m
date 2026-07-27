From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: use system packages for building
Date: Mon, 27 Jul 2026 02:28:16 +0000
Message-ID: <543743.c5086687937@nixpkgs.nixlore.dev>
In-Reply-To: <543743@nixpkgs.nixlore.dev>
References: <543743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543743#issuecomment-5086687937
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, thanks for pointing this out. I looked into it and this PR is unnecessary and even counterproductive:

1. **MySQL server build**: `WITH_SYSTEM_LIBS=ON` is an umbrella option that already sets `WITH_SSL`, `WITH_CURL`, `WITH_LZ4`, `WITH_ZSTD`, `WITH_ZLIB`, `WITH_ICU`, `WITH_PROTOBUF`, `WITH_EDITLINE`, and `WITH_FIDO` to `system`. Replacing it with explicit flags is less future-proof and silently drops FIDO (since `-DWITH_FIDO=system` was removed and `libfido2` was dropped from `buildInputs`).

2. **mysql-shell build**: The `-DWITH_SSL=system` and `-DWITH_CURL=system` flags added to `cmakeFlagsArray` are redundant. mysql-shell's `CMakeLists.txt` already hardcodes `SET(WITH_SSL "system")`, and `WITH_CURL` defaults to `system` (with no bundled alternative available).

3. **Removed buildInputs**: Removing `libfido2`, `readline`, `libevent`, `re2`, `ncurses`, `cyrus_sasl`, `openldap` etc. from `buildInputs` risks breaking the build or causing silent bundling on future updates.

The only potentially useful change is the build target rename (`mysqlrouter_all` -> `routing_guidelines-objects`) in 9.nix, but that's unrelated to using system packages and should be a separate fix if needed.

Closing this PR.
