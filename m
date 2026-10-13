From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] openshell-vm-driver: disable version check hook
Date: Tue, 13 Oct 2026 08:52:39 +0000
Message-ID: <573533.patch.efb632c3fdce@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/efb632c3fdce89005b11b47f5eb35e6fc20ea275
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell-vm-driver/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openshell-vm-driver/package.nix b/pkgs/by-name/op/openshell-vm-driver/package.nix
index 5a785d880f55..5f1e2336370e 100644
--- a/pkgs/by-name/op/openshell-vm-driver/package.nix
+++ b/pkgs/by-name/op/openshell-vm-driver/package.nix
@@ -29,6 +29,8 @@ pkgs.openshell.overrideAttrs (oldAttrs: {
   # Tests are run as part of the openshell package already.
   doCheck = false;
 
+  versionCheckHook = false;
+
   postPatch = ''
     # fill in package version to Cargo
     substituteInPlace Cargo.toml \
