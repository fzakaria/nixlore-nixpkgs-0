From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.columnize: disable bulk updates
Date: Fri, 14 Aug 2026 20:35:27 +0000
Message-ID: <552772.patch.03a1b0ddc4a9@nixpkgs.nixlore.dev>
In-Reply-To: <552772@nixpkgs.nixlore.dev>
References: <552772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552772/commits/03a1b0ddc4a94368e309b12b8006d6bd25a3c5ff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/columnize/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/columnize/default.nix b/pkgs/development/python-modules/columnize/default.nix
index 60ea54eceb94..ee80d8305845 100644
--- a/pkgs/development/python-modules/columnize/default.nix
+++ b/pkgs/development/python-modules/columnize/default.nix
@@ -12,8 +12,10 @@ buildPythonPackage rec {
   pyproject = true;
 
   # 3.11 is the git tag for the 0.3.11 version
-  # r-ryantm keeps trying to change the version to 3.11
+  # r-ryantm and update-python-libraries keeps trying to change the version to 3.11
   # nixpkgs-update: no auto update
+  passthru.skipBulkUpdate = true;
+
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "pycolumnize";
