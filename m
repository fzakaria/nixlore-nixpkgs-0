From: "lk251" <lk251@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] litellm: mark CVE-2026-40217 as known vulnerability
Date: Tue, 12 May 2026 13:42:06 +0000
Message-ID: <519432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519432
X-GitHub-Login: lk251
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This marks `litellm` in the 25.11 release branch as having a known vulnerability due to CVE-2026-40217.

The Nixpkgs security tracker issue #508886 lists `litellm 1.75.5@nixos-25.11`, `python312Packages.litellm 1.75.5@nixos-25.11`, and `python313Packages.litellm 1.75.5@nixos-25.11` as affected.

The issue describes arbitrary code execution via bytecode rewriting at `/guardrails/test_custom_code`. Since LiteLLM is commonly used as an LLM proxy/gateway and may hold provider credentials, marking this as a known vulnerability seems appropriate so users do not keep evaluating/rebuilding it silently.

Related issue:
- #508886

I am intentionally targeting `release-25.11` first because this affects the current stable channel.

## Things done

- [x] Added `meta.knownVulnerabilities` for CVE-2026-40217
- [x] Verified `nix-instantiate -A python312Packages.litellm` fails as insecure
- [x] Verified `nix-instantiate -A python313Packages.litellm` fails as insecure
- [x] Verified `nix-instantiate -A litellm` fails as insecure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519432
base-commit: abd86c209d00a72058ea751e15fbff71c92e5ae5
