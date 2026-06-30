From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pdfcpu: use space tolerant Bash array ldflags assignment
Date: Tue, 30 Jun 2026 04:15:29 +0000
Message-ID: <536888.patch.83b00deddbaf@nixpkgs.nixlore.dev>
In-Reply-To: <536888@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888/commits/83b00deddbaf29a8920d5755d40f283aad0e4452
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcpu/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
index 6ed6245615ee..6f6d16fee2e1 100644
--- a/pkgs/by-name/pd/pdfcpu/package.nix
+++ b/pkgs/by-name/pd/pdfcpu/package.nix
@@ -48,8 +48,10 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
-    ldflags+=" -X main.date=$(cat SOURCE_DATE)"
+    ldflags+=(
+      "-X 'main.commit=$(cat COMMIT)'"
+      "-X 'main.date=$(cat SOURCE_DATE)'"
+    )
   '';
 
   nativeBuildInputs = [
