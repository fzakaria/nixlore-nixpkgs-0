From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] iproute2: `strictDeps` & `__structuredAttrs`
Date: Wed, 10 Jun 2026 23:08:41 +0000
Message-ID: <530539.patch.f4d68ec73cb3@nixpkgs.nixlore.dev>
In-Reply-To: <530539@nixpkgs.nixlore.dev>
References: <530539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530539/commits/f4d68ec73cb33eccd8edbf5e4b69c169c7fa2175
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change
---
 pkgs/by-name/ip/iproute2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index ba4c27edf6ff..dd3baede3a0f 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     libbpf
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
