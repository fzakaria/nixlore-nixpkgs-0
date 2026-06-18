From: "DamitusThyYeetus123" <DamitusThyYeetus123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic: Fails to build bootstrapping tools when ran on an already musl system
Date: Thu, 18 Jun 2026 08:59:33 +0000
Message-ID: <532935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532935
X-GitHub-Login: DamitusThyYeetus123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using pkgsStatic on a system which already uses musl by default (e.g. by setting `nixpkgs.hostPlatform.config = "x86_64-unknown-linux-musl"`), any package using pkgsStatic fails to build the gcc toolchain and bootstrapping tools, erroring with: `collect2: fatal error: cannot find 'ld'`. This is likely due to collect2 not finding and using `x86_64-unknown-linux-musl-ld` and not treating the system as cross-compiled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532935
