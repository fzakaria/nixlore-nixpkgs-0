From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-pyocd: fix runtime dependency check
Date: Tue, 24 Nov 2026 23:28:59 +0000
Message-ID: <592738.patch.db9f80846fc1@nixpkgs.nixlore.dev>
In-Reply-To: <592738@nixpkgs.nixlore.dev>
References: <592738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592738/commits/db9f80846fc1b66f2834f1a73f1a01f41b8fa84e
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/spsdk-pyocd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index b1c220c1c4a4..be25a3c09202 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
     "pyocd"
   ];
 
+  # Prevent circular dependency: spsdk depends on spsdk-pyocd
+  pythonRemoveDeps = [ "spsdk" ];
+
   dependencies = [
     pyocd
   ];
