From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] j2lint: Add nix-update-script
Date: Tue, 15 Sep 2026 16:20:40 +0000
Message-ID: <563629.patch.70655a45c172@nixpkgs.nixlore.dev>
In-Reply-To: <563629@nixpkgs.nixlore.dev>
References: <563629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563629/commits/70655a45c172f64a37bde33eb77e9d5621828222
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/j2lint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/j2lint/default.nix b/pkgs/development/python-modules/j2lint/default.nix
index 9938c05024b0..00c0f0a57b91 100644
--- a/pkgs/development/python-modules/j2lint/default.nix
+++ b/pkgs/development/python-modules/j2lint/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   jinja2,
   lib,
+  nix-update-script,
   pytest-cov-stub,
   pytestCheckHook,
   rich,
@@ -35,6 +36,8 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/aristanetworks/j2lint";
     description = "Jinja2 Linter CLI";
