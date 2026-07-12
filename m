From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] diffoscope: support androguard 4.1.4
Date: Sun, 12 Jul 2026 11:42:28 +0000
Message-ID: <541022.patch.7d9f6f032a05@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022/commits/7d9f6f032a0530730cbecd3bb689e8b8d8533a26
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle both the dictionary representation used by older Androguard releases and the signing-block list introduced in 4.1.4.

Assisted-by: OpenAI Codex, GPT-5
---
 .../di/diffoscope/androguard-4.1.4.patch      | 20 +++++++++++++++++++
 pkgs/by-name/di/diffoscope/package.nix        |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/di/diffoscope/androguard-4.1.4.patch

diff --git a/pkgs/by-name/di/diffoscope/androguard-4.1.4.patch b/pkgs/by-name/di/diffoscope/androguard-4.1.4.patch
new file mode 100644
index 000000000000..74c9b659636b
--- /dev/null
+++ b/pkgs/by-name/di/diffoscope/androguard-4.1.4.patch
@@ -0,0 +1,20 @@
+diff --git a/diffoscope/comparators/apk.py b/diffoscope/comparators/apk.py
+index 061fbbb0..ce49b835 100644
+--- a/diffoscope/comparators/apk.py
++++ b/diffoscope/comparators/apk.py
+@@ -335,7 +335,14 @@ def get_v2_signing_keys(path):
+         return "\n".join(textwrap.wrap(binascii.hexlify(x).decode("utf-8")))
+
+     output = []
+-    for k, v in sorted(instance._v2_blocks.items()):
++    blocks = instance._v2_blocks
++    if isinstance(blocks, dict):
++        blocks = blocks.items()
++    else:
++        # androguard >= 4.1.4 preserves blocks with duplicate IDs in a list.
++        blocks = ((block.id, block.data) for block in blocks)
++
++    for k, v in sorted(blocks):
+         output.append("Key {}:\n{}\n".format(hex(k), format_key(v)))
+
+     return "\n".join(output)
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 07d162eb907f..3fb5bc7fe196 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -126,6 +126,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   patches = [
+    ./androguard-4.1.4.patch
     ./ignore_links.patch
   ];
 
