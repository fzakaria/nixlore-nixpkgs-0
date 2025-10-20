From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxKernel.kernels.linux_{zen,lqx}: modify update script for sha256 -> hash
Date: Mon, 20 Oct 2025 13:35:31 +0000
Message-ID: <453868.patch.109601b308c8@nixpkgs.nixlore.dev>
In-Reply-To: <453868@nixpkgs.nixlore.dev>
References: <453868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453868/commits/109601b308c805383229a4acaacbff55f3ee5915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/update-zen.py | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
index 5fe19ef8cb84..442b27572ed4 100755
--- a/pkgs/os-specific/linux/kernel/update-zen.py
+++ b/pkgs/os-specific/linux/kernel/update-zen.py
@@ -45,7 +45,11 @@ def nix_prefetch_git(url, rev):
         '--url', url,
         '--rev', rev,
         '--fetch-submodules'])
-    return json.loads(out)['sha256']
+    sha256_hash = json.loads(out)['sha256']
+    sri_hash = subprocess.check_output([
+        'nix-hash', '--type', 'sha256', '--to-sri', sha256_hash
+    ]).decode('utf-8').rstrip()
+    return sri_hash
 
 
 def nix_prefetch_url(url, unpack=False):
@@ -58,7 +62,7 @@ def nix_prefetch_url(url, unpack=False):
     return out.decode('utf-8').rstrip()
 
 
-def update_file(relpath, variant, version, suffix, sha256):
+def update_file(relpath, variant, version, suffix, hash):
     file_path = os.path.join(DIR, relpath)
     with fileinput.FileInput(file_path, inplace=True) as f:
         for line in f:
@@ -72,8 +76,8 @@ def update_file(relpath, variant, version, suffix, sha256):
                 f'      suffix = "{suffix}"; # {variant}',
                 result)
             result = re.sub(
-                fr'^      sha256 = ".+"; # {variant}',
-                f'      sha256 = "{sha256}"; # {variant}',
+                fr'^      hash = ".+"; # {variant}',
+                f'      hash = "{hash}"; # {variant}',
                 result)
             print(result, end='')
 
