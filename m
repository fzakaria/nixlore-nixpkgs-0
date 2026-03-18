From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gradio: mark insecure
Date: Wed, 18 Mar 2026 00:44:11 +0000
Message-ID: <500876.patch.3e90959b74e2@nixpkgs.nixlore.dev>
In-Reply-To: <500876@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876/commits/3e90959b74e2bf88a2a29fb453c3eca26551b608
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/496131
closes https://github.com/NixOS/nixpkgs/issues/496130
closes https://github.com/NixOS/nixpkgs/issues/496125
---
 pkgs/development/python-modules/gradio/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 03872f6ecd5f..cdb1b71c2b3b 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -379,5 +379,11 @@ buildPythonPackage rec {
     description = "Python library for easily interacting with trained machine learning models";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pbsds ];
+    knownVulnerabilities = [
+      "gradio v5 is unmaintained, upgrade to v6 on nixos-unstable"
+      "CVE-2026-27167" # https://github.com/NixOS/nixpkgs/issues/496131
+      "CVE-2026-28416" # https://github.com/NixOS/nixpkgs/issues/496130
+      "CVE-2026-28415" # https://github.com/NixOS/nixpkgs/issues/496125
+    ];
   };
 }
