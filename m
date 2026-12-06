From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux: use sri hashes in update script
Date: Sun, 06 Dec 2026 06:52:58 +0000
Message-ID: <598229.patch.b1665cfdb035@nixpkgs.nixlore.dev>
In-Reply-To: <598229@nixpkgs.nixlore.dev>
References: <598229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598229/commits/b1665cfdb0355f193eea17923253580bf17568a4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also add FORCE to allow regenerating hashes
---
 .../linux/kernel/update-mainline.py           | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
index abbdc8e02c64..88d0e6f40e92 100755
--- a/pkgs/os-specific/linux/kernel/update-mainline.py
+++ b/pkgs/os-specific/linux/kernel/update-mainline.py
@@ -80,12 +80,20 @@ def get_hash(kernel: KernelRelease):
     else:
         args = []
 
-    hash = (
-        subprocess.check_output(["nix-prefetch-url", kernel.link] + args)
-        .decode()
-        .strip()
+    hash = subprocess.check_output(
+        [
+            "nix",
+            "--extra-experimental-features",
+            "nix-command",
+            "store",
+            "prefetch-file",
+            "--json",
+            kernel.link,
+        ]
+        + args
     )
-    return f"sha256:{hash}"
+
+    return json.loads(hash)["hash"]
 
 
 def get_oldest_branch(kernels) -> Version:
@@ -124,7 +132,7 @@ def main():
         nixpkgs_branch = branch.replace(".", "_")
 
         old_version = all_kernels.get(branch, {}).get("version")
-        if old_version == kernel.version:
+        if old_version == kernel.version and os.environ.get("FORCE") != "1":
             print(f"linux_{nixpkgs_branch}: {kernel.version} is latest, skipping...")
             continue
 
