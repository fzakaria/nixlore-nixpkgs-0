From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mqtt-exporter: relax promethus-client constraint
Date: Sun, 14 Jun 2026 09:34:39 +0000
Message-ID: <531599.patch.2b23cc5dd1c4@nixpkgs.nixlore.dev>
In-Reply-To: <531599@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599/commits/2b23cc5dd1c468601d0adc37d90c8db907cf247d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
index cee141656e8b..5ccf8c0798fa 100644
--- a/pkgs/by-name/mq/mqtt-exporter/package.nix
+++ b/pkgs/by-name/mq/mqtt-exporter/package.nix
@@ -23,6 +23,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     prometheus-client
   ];
 
+  pythonRelaxDeps = [ "prometheus-client" ];
+
   nativeCheckInputs = with python3.pkgs; [
     pytest-mock
     pytestCheckHook
