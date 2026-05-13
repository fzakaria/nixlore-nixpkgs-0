From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: Only the first subPackage is built when __structuredAttrs is enabled
Date: Wed, 13 May 2026 14:17:44 +0000
Message-ID: <519801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519801
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `subPackages` is a list of multiple elements, only the first will be built while `__,structuredAttrs` is enabled.

This can be easily tested in the `neo-cowsay` package:
1. Build `neo-cowsay` and see it results in two binaries
2. Set `__structuredAttrs = true`
3. Rebuild and see it results in only a single binary

The issue does not occur if the subpackages are manually concatenated into a single string.

Found in review of #515061
Part of #205690

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519801
