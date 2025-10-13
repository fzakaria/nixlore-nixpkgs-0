From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Helix's tree-sitter grammars from sources
Date: Mon, 13 Oct 2025 10:39:49 +0000
Message-ID: <451633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451633
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, Helix in nixpkgs reuses the tree-sitter grammars provided in the release tarball. I recently packaged Helix from master in my NUR repository, and I wanted to ensure we use the exact grammar versions corresponding to the specific commit, without relying on the built-in fetchers ([as upstream does](https://github.com/helix-editor/helix/blob/10c6a100c6e93b0dc175bf2f8b5a1afd66aebe2a/grammars.nix#L42)).

To achieve this, I wrote a simple Python script that populates a JSON file with all the required hashes. I've also written an update script that uses this approach to keep everything in sync with upstream, and it appears to work well.

If there's interest, I'd like to explore upstreaming this approach to nixpkgs so we can build Helix completely from source with reproducible grammar versions.

@danth @90-008 @zowoq

Reference implementation: https://github.com/aciceri/nur/tree/main/helix-master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451633
