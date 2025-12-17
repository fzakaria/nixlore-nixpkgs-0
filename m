From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-exporter: fix scripts section
Date: Wed, 17 Dec 2025 12:18:53 +0000
Message-ID: <471644.patch.a91693cb8576@nixpkgs.nixlore.dev>
In-Reply-To: <471644@nixpkgs.nixlore.dev>
References: <471644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471644/commits/a91693cb857612109401cd94430fa591c772632d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddb6940ed244b943ffaf4fe4103267503efdbe57)
---
 pkgs/by-name/mq/mqtt-exporter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
index b9d3ba617d4d..8ae7fe04a6aa 100644
--- a/pkgs/by-name/mq/mqtt-exporter/package.nix
+++ b/pkgs/by-name/mq/mqtt-exporter/package.nix
@@ -16,6 +16,12 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-z2y43sRlwgy3Bwhu8rvlTkf6HOT+v8kjo5FT3lo5CEA=";
   };
 
+  postPatch = ''
+    # https://github.com/kpetremann/mqtt-exporter/pull/117
+    substituteInPlace pyproject.toml \
+      --replace-fail  "mqtt_exporter.main:main" "mqtt_exporter.main:main_mqtt_exporter"
+  '';
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
