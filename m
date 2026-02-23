From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frigate: clean up process cmdlines in cpu stats
Date: Mon, 23 Feb 2026 00:21:02 +0000
Message-ID: <493172.patch.be8a4752d3d1@nixpkgs.nixlore.dev>
In-Reply-To: <493172@nixpkgs.nixlore.dev>
References: <493172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493172/commits/be8a4752d3d14f8881d9fdd8a713ab535b5e1313
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The process cmdline gets read from /proc/pid/cmdline which is a memory
allocation with a rounded up size. The psutil library looks for a
Null-terminated string, but apparently not all cmdlines have that.
---
 pkgs/by-name/fr/frigate/package.nix           |  2 ++
 .../fr/frigate/proc-cmdline-strip.patch       | 27 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fr/frigate/proc-cmdline-strip.patch

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index c159bef2ad1f..ca26f3f83c8b 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -98,6 +98,8 @@ python3Packages.buildPythonApplication rec {
     })
     # https://github.com/microsoft/onnxruntime/issues/26717
     ./onnxruntime-compat.patch
+    # https://github.com/blakeblackshear/frigate/pull/22089
+    ./proc-cmdline-strip.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/fr/frigate/proc-cmdline-strip.patch b/pkgs/by-name/fr/frigate/proc-cmdline-strip.patch
new file mode 100644
index 000000000000..426dd20ae266
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/proc-cmdline-strip.patch
@@ -0,0 +1,27 @@
+Strip trailing whitespace from process commandlines. This is annoying for exact
+process matches against Prometheus labels.
+
+https://github.com/blakeblackshear/frigate/pull/22089
+
+diff --git a/frigate/util/services.py b/frigate/util/services.py
+index b31a7eea3..f1e8f0f5f 100644
+--- a/frigate/util/services.py
++++ b/frigate/util/services.py
+@@ -118,7 +118,7 @@ def get_cpu_stats() -> dict[str, dict]:
+         pid = str(process.info["pid"])
+         try:
+             cpu_percent = process.info["cpu_percent"]
+-            cmdline = process.info["cmdline"]
++            cmdline = " ".join(process.info["cmdline"]).rstrip()
+ 
+             with open(f"/proc/{pid}/stat", "r") as f:
+                 stats = f.readline().split()
+@@ -152,7 +152,7 @@ def get_cpu_stats() -> dict[str, dict]:
+                 "cpu": str(cpu_percent),
+                 "cpu_average": str(round(cpu_average_usage, 2)),
+                 "mem": f"{mem_pct}",
+-                "cmdline": clean_camera_user_pass(" ".join(cmdline)),
++                "cmdline": clean_camera_user_pass(cmdline),
+             }
+         except Exception:
+             continue
