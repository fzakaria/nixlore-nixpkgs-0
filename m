From: "OriOnChip" <ori@orione.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mountpoint-s3: add mount.mount-s3 symlink
Date: Sat, 03 Oct 2026 17:30:31 +0000
Message-ID: <569898.patch.f0e789c5e703@nixpkgs.nixlore.dev>
In-Reply-To: <569898@nixpkgs.nixlore.dev>
References: <569898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569898/commits/f0e789c5e70368d88a314ec1603be45090cf5495
X-GitHub-Login: OriOnChip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mountpoint-s3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/mountpoint-s3/package.nix b/pkgs/by-name/mo/mountpoint-s3/package.nix
index dafb8e5d5c27..5efa161c3d11 100644
--- a/pkgs/by-name/mo/mountpoint-s3/package.nix
+++ b/pkgs/by-name/mo/mountpoint-s3/package.nix
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [ fuse3 ];
 
+  postInstall = ''
+    mkdir -p $out/sbin
+    ln -sf $out/bin/mount-s3 $out/sbin/mount.mount-s3
+  '';
+
   # The S3CrtClient doctest in mountpoint-s3-client constructs a real client,
   # which requires a TLS trust store unavailable in the sandbox.
   cargoTestFlags = [
