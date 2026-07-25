From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.locust-cloud: relax gevent dependency
Date: Sat, 25 Jul 2026 03:56:44 +0000
Message-ID: <545481.patch.03408319758f@nixpkgs.nixlore.dev>
In-Reply-To: <545481@nixpkgs.nixlore.dev>
References: <545481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545481/commits/03408319758fa793df77523d684dd8d1e96a081f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/locust-cloud/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index dce2b9aa76cb..2cc2f7ac812a 100644
--- a/pkgs/development/python-modules/locust-cloud/default.nix
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -44,6 +44,10 @@ buildPythonPackage rec {
     tomli
   ];
 
+  pythonRelaxDeps = [
+    "gevent"
+  ];
+
   nativeCheckInputs = [
     flask
     gevent-websocket
