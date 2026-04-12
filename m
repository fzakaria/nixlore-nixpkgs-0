From: "Mohit Mishra" <mohitmishra786687@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agentop: 0.1.1 -> 0.1.2
Date: Sun, 12 Apr 2026 19:39:33 +0000
Message-ID: <509351.patch.f2cab930b30c@nixpkgs.nixlore.dev>
In-Reply-To: <509351@nixpkgs.nixlore.dev>
References: <509351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509351/commits/f2cab930b30c2f8b86aee64ddd76814bc4902ca3
X-GitHub-Login: mohitmishra786
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to v0.1.2
- Fix vendorHash (correct NAR hash from Nix CI)
- Fix ldflags: use cmd package path, not main
- Add __structuredAttrs = true (required by nixpkgs-vet for new packages)
- Fix maintainers formatting (nixfmt: remove empty 'with lib.maintainers;')
---
 pkgs/by-name/ag/agentop/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/agentop/package.nix b/pkgs/by-name/ag/agentop/package.nix
index 9efe82491ecb..6a021a4f12c1 100644
--- a/pkgs/by-name/ag/agentop/package.nix
+++ b/pkgs/by-name/ag/agentop/package.nix
@@ -5,28 +5,30 @@
 }:
 buildGoModule rec {
   pname = "agentop";
-  version = "0.1.1";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mohitmishra786";
     repo = "agentop";
     rev = "v${version}";
-    hash = "sha256-7Wm9Y4M3saVRnRKZlfIlHbL5xTbVBms9BiwvBtblqlY=";
+    hash = "sha256-lJEWh6SRVekOFsKsuQE88VEoskQAvHm1rPtMq1RQbho=";
   };
 
-  vendorHash = "sha256-xGmv9sg+MsAR3dpjBr4LlHoLTQig8MsfkwuimJoE/ow=";
+  vendorHash = "sha256-AR1IpxAlwRK1uH3iBXMstIZJ/eIV9yeSYtYY2Q29rLg=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${version}"
+    "-X github.com/agentop-dev/agentop/cmd.Version=${version}"
   ];
 
   meta = {
     description = "Terminal dashboard for AI coding assistant sessions — token usage, cost, and cache efficiency";
     homepage = "https://github.com/mohitmishra786/agentop";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "agentop";
   };
 }
