From: "Luis Wirth" <lwirth2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPnpmDeps: remove the store's links directory
Date: Sun, 18 Oct 2026 14:59:37 +0000
Message-ID: <575633.patch.fcea063383b0@nixpkgs.nixlore.dev>
In-Reply-To: <575633@nixpkgs.nixlore.dev>
References: <575633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575633/commits/fcea063383b067b23888035741f350f37d0fe6fb
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm leaves an empty links directory in its store on Darwin only,
so the same lockfile hashes differently than on Linux.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 84098fa4c65d..ef0ec413985b 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -196,6 +196,9 @@ in
             # since https://github.com/pnpm/pnpm/releases/tag/v10.27.0
             rm -rf $storePath/{v3,v10,v11}/projects
 
+            # pnpm leaves this folder empty on Darwin only, so the hash would differ by platform
+            rm -rf $storePath/{v3,v10,v11}/links
+
             # Ensure consistent permissions
             # NOTE: For reasons not yet fully understood, pnpm might create files with
             # inconsistent permissions, for example inside the ubuntu-24.04
