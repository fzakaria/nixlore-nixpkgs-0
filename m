From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openpbs: disable fortify hardening
Date: Thu, 02 Apr 2026 22:31:26 +0000
Message-ID: <506153.patch.4461a27ef34e@nixpkgs.nixlore.dev>
In-Reply-To: <506153@nixpkgs.nixlore.dev>
References: <506153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506153/commits/4461a27ef34ef2fd69bd94e02bc77281b184d4c1
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/op/openpbs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
index ed4219ac6344..8a40f0213c82 100644
--- a/pkgs/by-name/op/openpbs/package.nix
+++ b/pkgs/by-name/op/openpbs/package.nix
@@ -73,6 +73,9 @@ stdenv.mkDerivation {
     munge
   ];
 
+  # https://github.com/openpbs/openpbs/issues/2713
+  hardeningDisable = [ "fortify" ];
+
   enableParallelBuilding = true;
 
   postPatch = ''
