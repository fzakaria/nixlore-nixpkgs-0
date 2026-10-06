From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdLibs: enable compression
Date: Tue, 06 Oct 2026 21:43:58 +0000
Message-ID: <571072.patch.ea5f9d859150@nixpkgs.nixlore.dev>
In-Reply-To: <571072@nixpkgs.nixlore.dev>
References: <571072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571072/commits/ea5f9d85915088edfc9636853da3d656203b6049
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without compression support libsystemd silently skips compressed journald
files, so after #569813 alloy (and probably others) don't ship any logs anymore.
The libraries are dlopen()ed, closure grows from 41.2M to 54.2M.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd4d48774311..c7fe51b5f7d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7912,6 +7912,7 @@ with pkgs;
   systemdLibs = systemdMinimal.override {
     pname = "systemd-minimal-libs";
     buildLibsOnly = true;
+    withCompression = true;
   };
   # We do not want to include ukify in the normal systemd attribute as it
   # relies on Python at runtime.
