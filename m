From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: Use hashed passwords for user accounts
Date: Wed, 15 Jul 2026 00:36:36 +0000
Message-ID: <519214.rc3583622736@nixpkgs.nixlore.dev>
In-Reply-To: <519214.rc3346114901@nixpkgs.nixlore.dev>
References: <519214@nixpkgs.nixlore.dev> <519214.rc3346114901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519214#discussion_r3583622736
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix

Agreed; I think this should block merging. The module's Basic Usage section currently says `passwordFile` contains a plaintext password. On a fresh 26.11 installation, following that documentation will configure hashed-password mode but supply plaintext credentials, causing every login to be rejected.

Please update the manual and the `password`/`passwordFile` option descriptions to explain that 26.11+ expects a PHC-format hash and how to generate one, and add a 26.11 release note. Upstream documents that `PASSWORDS_HASHED` changes all `SYNC_USER` passwords to PHC-format hashes.

AI-assisted disclosure: this review comment was prepared with Codex (GPT-5.6) and posted at the request of the reviewer, in line with the Nixpkgs Automation/AI policy.
