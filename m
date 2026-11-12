From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cynthion: retry nextpnr seeds on timing failure
Date: Thu, 12 Nov 2026 20:15:52 +0000
Message-ID: <587358.patch.f49c78009c15@nixpkgs.nixlore.dev>
In-Reply-To: <587358@nixpkgs.nixlore.dev>
References: <587358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587358/commits/f49c78009c15a5f675e17eff51edfe61b1313aca
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With yosys 0.71, two bitstreams miss timing at seed 0. Try a fixed list
of seeds and keep the first one that meets timing, so builds stay
deterministic without shipping bitstreams that fail timing.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 .../python-modules/cynthion/build_gateware.py | 58 +++++++++++--------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/cynthion/build_gateware.py b/pkgs/development/python-modules/cynthion/build_gateware.py
index d5c9b11ff534..5856042fba96 100644
--- a/pkgs/development/python-modules/cynthion/build_gateware.py
+++ b/pkgs/development/python-modules/cynthion/build_gateware.py
@@ -18,10 +18,11 @@ logger = logging.getLogger("build-gateware")
 
 BITSTREAMS = ["analyzer", "facedancer", "selftest"]
 
-# Pin the nextpnr placer seed so place-and-route is deterministic. Some
-# bitstreams (e.g. CynthionPlatformRev1D3/analyzer) are marginal on timing, and
-# without a fixed seed a build can non-deterministically miss the constraint.
-NEXTPNR_SEED = 0
+# Pinned nextpnr placer seeds, tried in order, so place-and-route stays
+# deterministic. Some bitstreams are marginal on timing and a toolchain update
+# can push one seed just below the constraint; the first seed that meets
+# timing wins.
+NEXTPNR_SEEDS = range(8)
 
 
 async def build_bitstream(
@@ -31,33 +32,40 @@ async def build_bitstream(
         log = logging.getLogger(f"build-gateware.{platform}.{bitstream}")
         log.info("build started")
 
-        env = os.environ.copy()
-        env["LUNA_PLATFORM"] = f"cynthion.gateware.platform:{platform}"
-        env["AMARANTH_nextpnr_opts"] = f"--seed {NEXTPNR_SEED}"
-
         out_dir = assets_dir / platform
         out_dir.mkdir(parents=True, exist_ok=True)
         out_path = out_dir / f"{bitstream}.bit"
 
-        process = await asyncio.create_subprocess_exec(
-            sys.executable,
-            "-m",
-            f"cynthion.gateware.{bitstream}.top",
-            "--output",
-            str(out_path),
-            env=env,
-            stdout=asyncio.subprocess.PIPE,
-            stderr=asyncio.subprocess.STDOUT,
-        )
+        for seed in NEXTPNR_SEEDS:
+            env = os.environ.copy()
+            env["LUNA_PLATFORM"] = f"cynthion.gateware.platform:{platform}"
+            env["AMARANTH_nextpnr_opts"] = f"--seed {seed}"
+
+            process = await asyncio.create_subprocess_exec(
+                sys.executable,
+                "-m",
+                f"cynthion.gateware.{bitstream}.top",
+                "--output",
+                str(out_path),
+                env=env,
+                stdout=asyncio.subprocess.PIPE,
+                stderr=asyncio.subprocess.STDOUT,
+            )
 
-        stdout, _ = await process.communicate()
-        log.info("\n%s", stdout.decode("utf-8", errors="replace"))
+            stdout, _ = await process.communicate()
+            output = stdout.decode("utf-8", errors="replace")
+            log.info("seed %d:\n%s", seed, output)
 
-        if process.returncode != 0:
-            raise RuntimeError(
-                f"{platform}/{bitstream} failed with exit code {process.returncode}"
-            )
-        log.info("build complete")
+            if process.returncode == 0:
+                log.info("build complete with seed %d", seed)
+                return
+            if "MHz (FAIL at" not in output:
+                break
+            log.warning("seed %d missed timing, retrying", seed)
+
+        raise RuntimeError(
+            f"{platform}/{bitstream} failed with exit code {process.returncode}"
+        )
 
 
 def collect_platforms() -> set[str]:
