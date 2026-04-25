From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yarn2nix: drop and throw for all of it
Date: Sat, 25 Apr 2026 22:19:18 +0000
Message-ID: <513497.patch.a3f6c41323d8@nixpkgs.nixlore.dev>
In-Reply-To: <513497@nixpkgs.nixlore.dev>
References: <513497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513497/commits/a3f6c41323d8713a671b58f8bc157cffd9cc01bc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yarn2nix-moretea/default.nix        |  543 ---
 .../yarn2nix-moretea/internal/fixup_bin.js    |   53 -
 .../internal/fixup_yarn_lock.js               |   49 -
 .../yarn2nix-moretea/nix/expectShFunctions.sh |   30 -
 .../tools/yarn2nix-moretea/yarn.nix           | 3308 -----------------
 .../yarn2nix-moretea/yarn2nix/.gitignore      |    1 -
 .../yarn2nix-moretea/yarn2nix/.prettierignore |    1 -
 .../yarn2nix-moretea/yarn2nix/bin/yarn2nix.js |   90 -
 .../yarn2nix/eslint.config.mjs                |   24 -
 .../yarn2nix/lib/fixPkgAddMissingSha1.js      |   64 -
 .../yarn2nix/lib/generateNix.js               |  179 -
 .../yarn2nix/lib/mapObjIndexedReturnArray.js  |   21 -
 .../yarn2nix/lib/urlToName.js                 |   28 -
 .../yarn2nix-moretea/yarn2nix/package.json    |   49 -
 .../tools/yarn2nix-moretea/yarn2nix/yarn.lock | 3229 ----------------
 pkgs/top-level/aliases.nix                    |    5 +
 pkgs/top-level/all-packages.nix               |    9 -
 17 files changed, 5 insertions(+), 7678 deletions(-)
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/default.nix
 delete mode 100755 pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js
 delete mode 100755 pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn.nix
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore
 delete mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock

[nixlore: this patch is 341758 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix-moretea/default.nix b/pkgs/development/tools/yarn2nix-moretea/default.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js b/pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh b/pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.prettierignore
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a3f6c41323d8713a671b58f8bc157cffd9cc01bc.patch
