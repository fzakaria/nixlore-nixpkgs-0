From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDenoPackage: add first custom fetcher script
Date: Thu, 11 Sep 2025 14:54:28 +0000
Message-ID: <442056.patch.dfbe5ea94a2f@nixpkgs.nixlore.dev>
In-Reply-To: <442056@nixpkgs.nixlore.dev>
References: <442056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442056/commits/dfbe5ea94a2f3bd5fb845381274c3cad69d6db78
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../builder-architecture.drawio.svg           |   4 +
 .../deno/fetch-deno-deps/readme.md            | 972 ++++++++++++++++++
 .../fetch-deno-deps/scripts/deno/.gitignore   |   1 +
 .../fetch-deno-deps/scripts/deno/default.nix  |  45 +
 .../fetch-deno-deps/scripts/deno/deno.json    |   5 +
 .../lockfile-transformer.ts                   | 240 +++++
 .../scripts/deno/src/types.d.ts               | 125 +++
 .../fetch-deno-deps/scripts/deno/src/utils.ts |  65 ++
 .../deno/fetch-deno-deps/shell.nix            |  13 +
 .../integration-tests/.gitignore              |   1 +
 .../integration-tests/default.nix             |  39 +
 .../integration-tests/deno.json               |   5 +
 .../integration-tests/readme.md               |  42 +
 .../integration-tests/shell.nix               |  14 +
 .../src/lockfileTransformer.test.ts           | 366 +++++++
 .../integration-tests/src/types.d.ts          |  36 +
 .../integration-tests/src/utils.ts            | 211 ++++
 pkgs/test/default.nix                         |   6 +
 pkgs/top-level/all-packages.nix               |  11 +
 19 files changed, 2201 insertions(+)
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/readme.md
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/shell.nix
 create mode 100644 pkgs/test/build-deno-package/integration-tests/.gitignore
 create mode 100644 pkgs/test/build-deno-package/integration-tests/default.nix
 create mode 100644 pkgs/test/build-deno-package/integration-tests/deno.json
 create mode 100644 pkgs/test/build-deno-package/integration-tests/readme.md
 create mode 100644 pkgs/test/build-deno-package/integration-tests/shell.nix
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/types.d.ts
 create mode 100644 pkgs/test/build-deno-package/integration-tests/src/utils.ts

[nixlore: this patch is 739730 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg b/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/shell.nix b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
diff --git a/pkgs/test/build-deno-package/integration-tests/.gitignore b/pkgs/test/build-deno-package/integration-tests/.gitignore
diff --git a/pkgs/test/build-deno-package/integration-tests/default.nix b/pkgs/test/build-deno-package/integration-tests/default.nix
diff --git a/pkgs/test/build-deno-package/integration-tests/deno.json b/pkgs/test/build-deno-package/integration-tests/deno.json
diff --git a/pkgs/test/build-deno-package/integration-tests/readme.md b/pkgs/test/build-deno-package/integration-tests/readme.md
diff --git a/pkgs/test/build-deno-package/integration-tests/shell.nix b/pkgs/test/build-deno-package/integration-tests/shell.nix
diff --git a/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts b/pkgs/test/build-deno-package/integration-tests/src/lockfileTransformer.test.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/types.d.ts b/pkgs/test/build-deno-package/integration-tests/src/types.d.ts
diff --git a/pkgs/test/build-deno-package/integration-tests/src/utils.ts b/pkgs/test/build-deno-package/integration-tests/src/utils.ts
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dfbe5ea94a2f3bd5fb845381274c3cad69d6db78.patch
