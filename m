From: "chengjilai" <chengjilai@sjtu.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx: enable __structuredAttrs (NPV-166)
Date: Fri, 07 Aug 2026 13:51:45 +0000
Message-ID: <550184.patch.eb3b70944dc6@nixpkgs.nixlore.dev>
In-Reply-To: <550184@nixpkgs.nixlore.dev>
References: <550184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550184/commits/eb3b70944dc656963fbca9c7b58871586d3ed727
X-GitHub-Login: chengjilai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lx/lx/package.nix b/pkgs/by-name/lx/lx/package.nix
index 5b8c9adf16be..9155a0f5f0f6 100644
--- a/pkgs/by-name/lx/lx/package.nix
+++ b/pkgs/by-name/lx/lx/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage rec {
   pname = "lx";
   version = "0.40.2";
 
+  __structuredAttrs = true; # required for new packages (NPV-166)
+
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
