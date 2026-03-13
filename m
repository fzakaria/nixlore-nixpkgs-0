From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:33:28 +0000
Message-ID: <499700.r3947451758@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#pullrequestreview-3947451758
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Enables `rpi-imager` to build and run on `aarch64-darwin` by switching to a Nix-native macOS app bundle installation and Darwin-specific Qt wrapping, while keeping the existing Linux wrapping behavior Linux-only.

**Changes:**
- Add Darwin-specific patching to skip `macdeployqt` and adjust upstream packaging behavior under Nix.
- Make wrapping conditional: use `wrapGAppsHook4` only on Linux and custom Qt wrapping of the `.app` executable on Darwin.
- Add a Darwin-only `passthru.tests.bundle` check and update installation logic to install the `.app` bundle on Darwin.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
