From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Sun, 31 May 2026 14:01:39 +0000
Message-ID: <525473.c4586943076@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4586943076
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current upstream implementation falls back to the system `PATH` for `rg`, but requires passing an [`isTrustedSystemPath`](https://github.com/google-gemini/gemini-cli/blob/v0.44.0/packages/core/src/utils/paths.ts#L525) check, which will fail in Nix currently.

Would it be better to add `/nix/store` to the `trustedPrefixes` list for wider compatibility?

---

Ah, I missed the earlier discussion about `/nix/store`.
That said, it's just a simple prefix check, no directory traversal anyway.
