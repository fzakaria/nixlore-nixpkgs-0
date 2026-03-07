From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LangGraph: Unsafe msgpack deserialization in LangGraph checkpoint loading
Date: Sat, 07 Mar 2026 17:09:47 +0000
Message-ID: <497642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497642
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28277](https://nvd.nist.gov/vuln/detail/CVE-2026-28277)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0561)
- affected package maintainers: cc @sarahec

## Description

LangGraph SQLite Checkpoint is an implementation of LangGraph CheckpointSaver that uses SQLite DB (both sync and async, via aiosqlite). In version 1.0.9 and prior, LangGraph checkpointers can load msgpack-encoded checkpoints that reconstruct Python objects during deserialization. If an attacker can modify checkpoint data in the backing store (for example, after a database compromise or other privileged write access to the persistence layer), they can potentially supply a crafted payload that triggers unsafe object reconstruction when the checkpoint is loaded. No known patch is public.

CVSS CVSS:3.1/AV:A/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `python312Packages.langgraph` (1.0.5@nixos-25.11)
- `python313Packages.langgraph` (1.0.5@nixos-25.11, 1.0.8@nixos-unstable)
- `python314Packages.langgraph` (1.0.8@nixos-unstable)

## Additional comment
```
https://github.com/langchain-ai/langgraph/security/advisories/GHSA-g48c-2wqr-h844
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497642
