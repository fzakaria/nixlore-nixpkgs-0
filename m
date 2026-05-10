From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.prometheus-flask-exporter: enable __darwinAllowLocalNetworking
Date: Sun, 10 May 2026 12:25:48 +0000
Message-ID: <518679.patch.8067ed5daa25@nixpkgs.nixlore.dev>
In-Reply-To: <518679@nixpkgs.nixlore.dev>
References: <518679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518679/commits/8067ed5daa25e11373226615def4efc06eeb6129
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prometheus-flask-exporter/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
index fb9fc96a4ba6..1d3e170eedc4 100644
--- a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
+++ b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     prometheus-client
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   enabledTestPaths = [ "tests/" ];
