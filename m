From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/85] xzar: don't build cuda/rocm on mac
Date: Sun, 24 May 2026 16:41:06 +0000
Message-ID: <523674.patch.10dcb9eb454d@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/10dcb9eb454d6f63f9329108bcb7fe18d09f14a1
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/xzar.sh b/xzar.sh
index 82a860811798..edec806ccc7a 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -24,9 +24,11 @@ build nix
 upload nix
 build mcporter
 upload mcporter
-build cudatoolkit
-upload cudatoolkit
-build rocmPackages.rocm-smi
-upload rocmPackages.rocm-smi
+if [ "$(uname)" != "Darwin" ]; then
+  build cudatoolkit
+  upload cudatoolkit
+  build rocmPackages.rocm-smi
+  upload rocmPackages.rocm-smi
+fi
 build lmstudio
 upload lmstudio
