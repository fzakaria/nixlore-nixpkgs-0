From: "dunv" <dunv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Mon, 13 Jul 2026 15:17:15 +0000
Message-ID: <527062.c4959527298@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-4959527298
X-GitHub-Login: dunv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks both for the review! Pushed two commits addressing the feedback:

**Changelog** (@Zocker1999NET / @applePrincess): rather than dropping it, I pointed `meta.changelog` at the upstream GitHub releases page (`https://github.com/microsoft/vscode-python-environments/releases/tag/v${finalAttrs.version}`), as @applePrincess suggested. That gives a working changelog and resolves the marketplace 404. This required moving the current pre-release pin (`1.33.2026052901`, an odd-minor date-versioned build with no matching Git tag) to a stable release so the `v${version}` tag resolves.

**Version**: bumped to **1.36.0** — the latest stable, which also supersedes the automated bump in #531561. (Went with 1.36.0 rather than 1.34.0 since it's current and the update script will track stable releases going forward.)

**Update script** (@applePrincess): added `passthru.updateScript = vscode-extension-update-script { };` like `charliermarsh.ruff`, and converted the derivation to the `finalAttrs` form so the changelog can reference the version.

Verified on x86_64-linux: builds, ships the correct native `pet` binary (`…/python-env-tools/bin/pet` is a Linux x86-64 ELF), and `meta.changelog` resolves (HTTP 200).
