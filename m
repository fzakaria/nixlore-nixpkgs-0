From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/qemu-vm: Allow 9p cache to be configured
Date: Thu, 20 Nov 2025 19:37:42 +0000
Message-ID: <463542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463542
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows user configuration of the type of 9p cache.

Under high contention store paths seem to be improperly cached inside of the VM when cache=loose is set. Generally this will manifest with null bytes or garbage appearing in the affected files. This change allows for users to set cache=none if they want slower but more correct tests or to use cache=fscache. Haven't tested fscache, but it is a valid 9p cache.

## Things done

default is kept as-is, so this should not be a breaking change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463542
base-commit: 6bea46b6c2b16063fc256d7bdcb11d5e9b410de5
