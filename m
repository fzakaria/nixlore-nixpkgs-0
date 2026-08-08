From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ao3downloader: fix build
Date: Sat, 08 Aug 2026 12:17:53 +0000
Message-ID: <550468.patch.5646fd4b5263@nixpkgs.nixlore.dev>
In-Reply-To: <550468@nixpkgs.nixlore.dev>
References: <550468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550468/commits/5646fd4b5263161de2bda2fe280edbbdece101e6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/ao3downloader/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index 3cfc39a324d2..87806a817ffa 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -33,6 +33,9 @@ python312Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "requests"
+    # upstream is avoiding upgrade to support x86_64-darwin
+    # which we no longer support anyway
+    "cryptography"
   ];
 
   pythonImportsCheck = [
