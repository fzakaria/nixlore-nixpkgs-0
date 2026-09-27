From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] libnvme: add -dev output
Date: Sun, 27 Sep 2026 20:41:06 +0000
Message-ID: <567637.patch.9f38fd712327@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/9f38fd712327a58776d4b0fbcb8776c5efa0996b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 5a54c11b87fb..3ebe6c6fca3f 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -27,7 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libnvme";
   version = "1.16.2";
 
-  outputs = [ "out" ] ++ lib.optionals withDocs [ "man" ];
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals withDocs [ "man" ];
 
   src = fetchFromGitHub {
     owner = "linux-nvme";
