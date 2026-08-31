From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hddtemp: enable strictDeps and structuredAttrs
Date: Mon, 31 Aug 2026 22:03:47 +0000
Message-ID: <558593.patch.96715a1b62a6@nixpkgs.nixlore.dev>
In-Reply-To: <558593@nixpkgs.nixlore.dev>
References: <558593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558593/commits/96715a1b62a6d4eea4c569a142606b0e656bcd4d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 336c64eb8dca8f4a09ebf25c42b103b5caa45ab6)
---
 pkgs/by-name/hd/hddtemp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hd/hddtemp/package.nix b/pkgs/by-name/hd/hddtemp/package.nix
index 6711d2e88358..7f758b018d26 100644
--- a/pkgs/by-name/hd/hddtemp/package.nix
+++ b/pkgs/by-name/hd/hddtemp/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests.nixos = nixosTests.hddtemp;
 
   meta = {
