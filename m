From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] s5cmd: inject version in the binary
Date: Mon, 13 Apr 2026 21:50:17 +0000
Message-ID: <509745.patch.b986c4fd2899@nixpkgs.nixlore.dev>
In-Reply-To: <509745@nixpkgs.nixlore.dev>
References: <509745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509745/commits/b986c4fd2899033626c411c6aa69008e7a6d8864
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make s5cmd version output the right version. It is also supposed to output
the git commit hash, but I'm not sure how to get it in a sane way.
---
 pkgs/by-name/s5/s5cmd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/s5/s5cmd/package.nix b/pkgs/by-name/s5/s5cmd/package.nix
index 28614a5a4ded..866de467bdde 100644
--- a/pkgs/by-name/s5/s5cmd/package.nix
+++ b/pkgs/by-name/s5/s5cmd/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  ldflags = [ "-X github.com/peak/s5cmd/v2/version.Version=v${finalAttrs.version}" ];
+
   # Skip e2e tests requiring network access
   excludedPackages = [ "./e2e" ];
 
