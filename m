From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nmaslib Hnswlib and Spotify Voyager HNSW Index Deserialization Heap Out-of-Bounds Write
Date: Tue, 10 Nov 2026 14:18:35 +0000
Message-ID: <586123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586123
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3427)

## [CVE-2026-124959](https://tracker.security.nixos.org/suggestions/by-id/68923) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-124959))

**Nmaslib Hnswlib and Spotify Voyager HNSW Index Deserialization Heap Out-of-Bounds Write**
The loadIndex function in nmslib hnswlib and Spotify Voyager does not verify that the element count in a serialized HNSW index is within the stored capacity used to allocate the heap buffer. An attacker can supply a crafted index file with an element count greater than the stored capacity, causing the loader to write beyond the allocated buffer and potentially crash the application when it loads the file.

### References

- https://m00dy.sh/notes/when-an-hnsw-index-lies-about-its-capacity
- https://github.com/nmslib/hnswlib
- https://github.com/spotify/voyager

## Affected packages

- `hnswlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hnswlib+in%3Atitle))
  - 0.9.0@master
  - 0.9.0@release-26.05
- `python313Packages.hnswlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.hnswlib+in%3Atitle))
  - 0.9.0@master
  - 0.9.0@release-26.05
- `python314Packages.hnswlib` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.hnswlib+in%3Atitle))
  - 0.9.0@master
  - 0.9.0@release-26.05

## Affected package maintainers

@natsukium

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586123
