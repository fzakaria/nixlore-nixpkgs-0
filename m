From: "safwannoobcoder" <safwan201125@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waterfox: fix nixpkgs-vet
Date: Fri, 14 Aug 2026 22:58:30 +0000
Message-ID: <552815.patch.9fe9688b8d08@nixpkgs.nixlore.dev>
In-Reply-To: <552815@nixpkgs.nixlore.dev>
References: <552815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552815/commits/9fe9688b8d08b8b1892bbd66888c2f632fe05fe8
X-GitHub-Login: safwannoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
index ce106fc6d7e8..2c682bf58b25 100644
--- a/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
+++ b/pkgs/by-name/wa/waterfox-bin-unwrapped/package.nix
@@ -33,6 +33,9 @@ let
   version = "6.6.17";
 in
 stdenv.mkDerivation {
+  strictDeps = true;
+  __structuredAttrs = true;
+
   inherit pname version;
 
   src = fetchurl {
