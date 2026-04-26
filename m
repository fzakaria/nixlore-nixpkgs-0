From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] easylpac: lookup lpac in $PATH on darwin, too
Date: Sun, 26 Apr 2026 11:09:20 +0000
Message-ID: <513669.patch.f2fcde71fc8e@nixpkgs.nixlore.dev>
In-Reply-To: <513669@nixpkgs.nixlore.dev>
References: <513669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513669/commits/f2fcde71fc8eed6a673f685881a31cb5d4611537
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easylpac/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
index 138c47d8a1f2..b425ea736555 100644
--- a/pkgs/by-name/ea/easylpac/package.nix
+++ b/pkgs/by-name/ea/easylpac/package.nix
@@ -31,6 +31,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-52I8hlnoHPhygwr0dxDP50X2A7Gsh0v/0SGQFH3FG/8=";
 
+  # also include $PATH lookup logic for `lpac` in the darwin case.
+  postPatch = ''
+    substituteInPlace config.go --replace-fail \
+      'case "linux":' 'case "linux", "darwin":'
+  '';
+
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
