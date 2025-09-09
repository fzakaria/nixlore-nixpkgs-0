From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-deluge-exporter: 2.4.0 -> 2.4.1
Date: Tue, 09 Sep 2025 21:57:46 +0000
Message-ID: <441597.patch.b4950a7824ec@nixpkgs.nixlore.dev>
In-Reply-To: <441597@nixpkgs.nixlore.dev>
References: <441597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441597/commits/b4950a7824ec4af98d7325f6c22acd9545822294
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-deluge-exporter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
index c92fb681a316..a82e86ce9e88 100644
--- a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
@@ -4,15 +4,18 @@
   fetchFromGitHub,
 }:
 
+let
+  version = "2.4.1";
+in
 python3.pkgs.buildPythonApplication {
   pname = "deluge-exporter";
-  version = "2.4.0-unstable-2024-06-02";
+  inherit version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ibizaman";
     repo = "deluge_exporter";
-    rev = "8d446c8cba4a324aa052e66c115121b23adc970f";
+    tag = "v${version}";
     hash = "sha256-1brLWx6IEGffcvHPCkz10k9GCNQIXXJ9PYZuEzlKHTA=";
   };
 
