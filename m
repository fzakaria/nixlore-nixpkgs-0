From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netexec: fix read-only nxc.conf file
Date: Fri, 26 Dec 2025 06:37:10 +0000
Message-ID: <474254.patch.b81005737857@nixpkgs.nixlore.dev>
In-Reply-To: <474254@nixpkgs.nixlore.dev>
References: <474254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474254/commits/b81005737857834d57051ee4674ae7a778317041
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netexec/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 33b19d0428b8..4f522f089b77 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -48,6 +48,10 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   postPatch = ''
+    substituteInPlace nxc/first_run.py \
+      --replace-fail "from os import mkdir" "from os import mkdir, chmod" \
+      --replace-fail "shutil.copy(default_path, NXC_PATH)" $'shutil.copy(default_path, CONFIG_PATH)\n        chmod(CONFIG_PATH, 0o600)'
+
     substituteInPlace pyproject.toml \
       --replace-fail " @ git+https://github.com/Pennyw0rth/Certipy" "" \
       --replace-fail " @ git+https://github.com/fortra/impacket" "" \
