From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Sun, 13 Sep 2026 22:39:54 +0000
Message-ID: <562994.c5656663149@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#issuecomment-5656663149
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My AI (opencode Big Pickle model) came with the following review:

Review of nixpkgs PR 562994 (openbao 2.6.2 → 2.7.0-beta + plugins) is complete. The reviewer built everything: all 21 plugin derivations and the NixOS test pass, shared hashes verified legitimate.

Key findings, by severity:

- **Medium — `withHsm` removal breaks existing configs**: dropping the arg makes `pkgs.openbao.override { withHsm = ...; }` hard-eval-error, and Linux users relying on the default silently lose builtin HSM. Suggested keeping it as a deprecated arg with `lib.warn`.
- **Low — module-injected `settings.plugin_directory`/`plugin`** (openbao.nix:124-134) hard-merge with any pre-existing user stanzas on upgrade; `plugin_directory` could be `lib.mkDefault`.
- **Low — bind-mount collision check** only keys on `pluginType/pluginName`, not `meta.mainProgram`; no current package collides but it's cheap to add.
- **Low — `kms` registration and `secrets-gitlab`** are unexercised in the test.
- **Process — release notes missing** for the breaking bump.

Items 1 and 2 are what will actually affect real users on upgrade; none block the approach. The review didn't generate a written file, so if you'd like I can draft inline review comments for `git review`/GitHub, or address specific findings (e.g., fixing the `withHsm` deprecation).
