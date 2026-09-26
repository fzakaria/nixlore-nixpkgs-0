From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/51] nixosTests.paperclip: advertise durable lineage Stop from the fake gateway
Date: Sat, 26 Sep 2026 21:01:15 +0000
Message-ID: <567242.patch.024e497e227c@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/024e497e227c49f0712a1d6b6cb434979df60d73
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application requires owned Hermes admissions to come from a worker
that advertises runs_recovery: durable lineage Stop, admission binding
and ordinary Stop admission. The fixture already binds admissions to
their idempotency keys and admits Stop. Advertise the capability and
return single-member lineage Stop receipts.
---
 nixos/tests/paperclip.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
index 195c21a8c6bd..b18d3f8ff7c4 100644
--- a/nixos/tests/paperclip.nix
+++ b/nixos/tests/paperclip.nix
@@ -121,7 +121,12 @@ let
                 if not (root / "stop-blocked").exists() and runs[run_id]["status"] == "running":
                     runs[run_id]["status"] = "cancelled"
                     runs[run_id]["stops"] += 1
-                self.send_json(200, {"run_id": run_id, "status": runs[run_id]["status"]})
+                status = runs[run_id]["status"]
+                self.send_json(200, {
+                    "run_id": run_id, "status": status, "stop_requested": True,
+                    "lineage_settled": status != "running",
+                    "lineage": [{"run_id": run_id, "status": status}],
+                })
             else:
                 self.send_json(404, {"error": "missing"})
 
@@ -135,10 +140,18 @@ let
                 self.send_json(200, {"status": "ok"})
                 return
             if self.path == "/v1/capabilities":
-                self.send_json(200, {"features": {"runs_execution_context": {
-                    "version": 1, "mode": "precondition", "backends": ["local"],
-                    "lifetimes": ["wait_for_jobs"], "stop_admission": True,
-                }}})
+                self.send_json(200, {"features": {
+                    "runs_execution_context": {
+                        "version": 1, "mode": "precondition", "backends": ["local"],
+                        "lifetimes": ["wait_for_jobs"], "stop_admission": True,
+                    },
+                    # Fixture runs are single-member lineages; admissions are
+                    # bound to their idempotency key and Stop can be admitted.
+                    "runs_recovery": {
+                        "version": 1, "durable_lineage_stop": True,
+                        "admission_binding": 1, "ordinary_stop_admission": True,
+                    },
+                }})
                 return
             run_id = self.path.split("/")[3] if self.path.startswith("/v1/runs/") else ""
             run = runs.get(run_id)
