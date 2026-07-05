From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stalwart_0_16: use ThinLTO and 16 codegen units on aarch64
Date: Sun, 05 Jul 2026 08:49:44 +0000
Message-ID: <538609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538609
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra aarch64 builders time out compiling the stalwart server with the upstream cargo release profile (fat LTO + codegen-units = 1). Switch to ThinLTO and 16 codegen units on aarch64 to retain most of the release optimization while making the final link step tractable for the builder.

If ThinLTO still misses Hydra's 2h30 timeout, the follow-up is either `CARGO_PROFILE_RELEASE_LTO = "false"` or a `meta.timeout` bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538609
base-commit: d8d90681a63179ba35c35793cad908384d21a314
