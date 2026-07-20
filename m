From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kanbn: init at 0.6.0
Date: Mon, 20 Jul 2026 13:28:32 +0000
Message-ID: <543850.r4735349984@nixpkgs.nixlore.dev>
In-Reply-To: <543850@nixpkgs.nixlore.dev>
References: <543850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543850#pullrequestreview-4735349984
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Introduces **kanbn (v0.6.0)** to nixpkgs, including a NixOS service module and integration test coverage for a self-hosted deployment flow (standalone Next.js build + PostgreSQL migrations), plus two small upstream patches needed for sandboxed builds and correct redirect behavior behind reverse proxies.

**Changes:**
- Add `pkgs/by-name/ka/kanbn/package.nix` to build and package the Kanbn standalone server and migration tooling.
- Add a new NixOS module `services.kanbn` with systemd units for migrations + web service.
- Add a NixOS test verifying nginx-proxied operation, redirect base URL handling, and basic user sign-up.

### Reviewed changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated 1 comment.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/ka/kanbn/package.nix | New derivation to build Kanbn with pnpm, install standalone Next.js output, and provide runtime wrappers. |
| pkgs/by-name/ka/kanbn/use-local-plus-jakarta-sans.patch | Avoids `next/font/google` network fetch by switching to a locally provided font file. |
| pkgs/by-name/ka/kanbn/respect-base-url-in-login-redirect.patch | Ensures `/`→`/login` redirect respects `NEXT_PUBLIC_BASE_URL` to avoid leaking internal hosts behind proxies. |
| nixos/modules/services/web-apps/kanbn.nix | New NixOS module configuring env, PostgreSQL provisioning, and systemd services for Kanbn. |
| nixos/tests/web-apps/kanbn.nix | New NixOS test covering nginx proxying, redirect correctness, and sign-up endpoint behavior. |
| nixos/tests/all-tests.nix | Registers the new `kanbn` test in the global test set. |
| nixos/modules/module-list.nix | Adds the new Kanbn service module to the module list. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
