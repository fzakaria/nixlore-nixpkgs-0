From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?mvfst_did_not_adequately_merge_or_compact_out-of-order_STREAM_f?= =?utf-8?q?rame_=E2=80=A6?=
Date: Thu, 12 Nov 2026 20:01:10 +0000
Message-ID: <587341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587341
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3449)

## [CVE-2026-119234](https://tracker.security.nixos.org/suggestions/by-id/71281) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119234))

**mvfst did not adequately merge or compact out-of-order STREAM frame …**
mvfst did not adequately merge or compact out-of-order STREAM frame data, and a small received fragment could keep a much larger receive buffer alive. QUIC flow control limits the number of buffered stream bytes, but not this per-fragment memory and bookkeeping. A remote, unauthenticated QUIC peer could send many small, non-contiguous stream fragments to make an endpoint consume memory far in excess of its advertised receive window and spend increasing CPU time reassembling stream data, leading to denial of service. This issue affects mvfst versions prior to v2026.11.09.0.

### References

- https://www.facebook.com/security/advisories/cve-2026-119234 (`x_refsource_CONFIRM`)
- https://github.com/meta/mvfst/commit/7e5cff58e8cbed87793141ceeca0a8a343c67c44 (`x_refsource_MISC`)

## Affected packages

- `mvfst` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mvfst+in%3Atitle))
  - 2026.07.27.00@master
  - 2026.01.19.00@release-26.05

## Affected package maintainers

@emilazy, @risicle, @lf-, @techknowlogick

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587341
