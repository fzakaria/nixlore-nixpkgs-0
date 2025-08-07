From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fabric: disable failing tests
Date: Thu, 07 Aug 2025 20:48:49 +0000
Message-ID: <431841.patch.e752a3420192@nixpkgs.nixlore.dev>
In-Reply-To: <431841@nixpkgs.nixlore.dev>
References: <431841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431841/commits/e752a3420192be32ed280b6feef276994efe6a2f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index cc77add86616..ada40a9ba905 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -61,6 +61,11 @@ buildPythonPackage rec {
     # https://github.com/fabric/fabric/issues/2341
     "client_defaults_to_a_new_SSHClient"
     "defaults_to_auto_add"
+
+    # Fixture "fake_agent" called directly. Fixtures are not meant to be called directly
+    "no_stdin"
+    "fake_agent"
+    "fake"
   ];
 
   meta = {
