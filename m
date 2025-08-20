From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] systemd: add bash to disallowedRequisites
Date: Wed, 20 Aug 2025 18:39:24 +0000
Message-ID: <435351.patch.294b2f54afb4@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/294b2f54afb46198e382ffd941595bcbe0a137eb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5cf58f5ccbe8..5e1585164c5c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -64,6 +64,7 @@
   withKexectools ? lib.meta.availableOn stdenv.hostPlatform kexec-tools,
   kexec-tools,
   bash,
+  bashNonInteractive,
   libmicrohttpd,
   libfido2,
   p11-kit,
@@ -908,6 +909,11 @@ stdenv.mkDerivation (finalAttrs: {
         )
       );
 
+  disallowedRequisites = [
+    bash
+    bashNonInteractive
+  ];
+
   passthru = {
     # The `interfaceVersion` attribute below points out the incompatibilities
     # between systemd versions. When the new systemd build is
