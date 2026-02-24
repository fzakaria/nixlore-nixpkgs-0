From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/netbird:_add_client_options_for_DNS,_rout?= =?utf-8?q?ing,_SSH,_rosenpass_an=E2=80=A6?=
Date: Tue, 24 Feb 2026 16:40:02 +0000
Message-ID: <487627.c3953357091@nixpkgs.nixlore.dev>
In-Reply-To: <487627@nixpkgs.nixlore.dev>
References: <487627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487627#issuecomment-3953357091
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb thanks for taking a look at this + directing me to RFC 0042. The convention makes sense to me and definitely seems more "nix-y" than what I had done before.

In this latest version I've removed all the typed options and instead added:
- An extraEnvironment option - an attrsOf str that merges with the module's computed env vars using //, so user values cleanly override defaults. This should adhere to the RFC 0042 "structural escape hatch" pattern. (The existing environment option uses module merging which rejects conflicts with computed keys like NB_STATE_DIR, so extraEnvironment is needed as a separate option.)

- A rewritten netbird.md that explains both escape hatches (extraEnvironment for NB_* env vars, config for config.json keys), shows categorized examples for each feature area (DNS, routing, rosenpass, SSH, etc.), and links to the upstream env var reference.

- Updated tests 

Also realized I forgot to set myself as the maintainer for this module (whoops), so I've done that too.
