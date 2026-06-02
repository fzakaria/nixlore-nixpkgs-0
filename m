From: "OttNorml" <2350859+ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] semgrep: add pytest plugins used by checks
Date: Tue, 02 Jun 2026 21:25:40 +0000
Message-ID: <527300.patch.208a63107cc9@nixpkgs.nixlore.dev>
In-Reply-To: <527300@nixpkgs.nixlore.dev>
References: <527300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527300/commits/208a63107cc9ffce018b0b53eef00da566a2da0b
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add requests-mock and pytest-asyncio to nativeCheckInputs.

The enabled upstream checks use the requests_mock fixture, and the pytest configuration references asyncio_mode.
---
 pkgs/development/python-modules/semgrep/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 3b799e87c004..69df6e0beeb5 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -38,9 +38,11 @@
 
   # python check dependencies
   flaky,
+  pytest-asyncio,
   pytest-freezegun,
   pytest-mock,
   pytest-snapshot,
+  requests-mock,
   types-freezegun,
 }:
 
@@ -124,9 +126,11 @@ buildPythonPackage rec {
     pytestCheckHook
 
     flaky
+    pytest-asyncio
     pytest-freezegun
     pytest-mock
     pytest-snapshot
+    requests-mock
     types-freezegun
   ];
 
