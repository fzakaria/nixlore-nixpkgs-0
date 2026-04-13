From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] s5cmd: fix build with macOS sandbox
Date: Mon, 13 Apr 2026 21:50:18 +0000
Message-ID: <509745.patch.5429a4f05630@nixpkgs.nixlore.dev>
In-Reply-To: <509745@nixpkgs.nixlore.dev>
References: <509745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509745/commits/5429a4f056308d2d9ac49c66b5b00d09a7900cb5
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s5/s5cmd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/s5/s5cmd/package.nix b/pkgs/by-name/s5/s5cmd/package.nix
index 866de467bdde..11744dc11fe3 100644
--- a/pkgs/by-name/s5/s5cmd/package.nix
+++ b/pkgs/by-name/s5/s5cmd/package.nix
@@ -22,6 +22,9 @@ buildGoModule (finalAttrs: {
   # Skip e2e tests requiring network access
   excludedPackages = [ "./e2e" ];
 
+  # Fix tests creating network sockets on macOS
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/peak/s5cmd";
     description = "Parallel S3 and local filesystem execution tool";
