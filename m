From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prometheus-flask-exporter: skip test that breaks under prometheus-client 0.24
Date: Sun, 10 May 2026 12:25:47 +0000
Message-ID: <518679.patch.7943599a1439@nixpkgs.nixlore.dev>
In-Reply-To: <518679@nixpkgs.nixlore.dev>
References: <518679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518679/commits/7943599a1439bad9a459cfa42dd5e82d68270493
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prometheus-flask-exporter/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
index 32a3ed949336..fb9fc96a4ba6 100644
--- a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
+++ b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_group_by_lambda_is_not_supported"
+    # prometheus-client 0.24 moved CONTENT_TYPE_LATEST to version=1.0.0 while choose_encoder still defaults to 0.0.4
+    "test_default_format"
   ];
 
   meta = {
