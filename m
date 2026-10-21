From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requests-hardened: fix build with current uv-build
Date: Wed, 21 Oct 2026 01:43:03 +0000
Message-ID: <576636.patch.24a32198955c@nixpkgs.nixlore.dev>
In-Reply-To: <576636@nixpkgs.nixlore.dev>
References: <576636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576636/commits/24a32198955c7efcba2e9a4590d19a36d3e3f0ce
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/requests-hardened/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/requests-hardened/default.nix b/pkgs/development/python-modules/requests-hardened/default.nix
index dc3f933d42c5..b86c999a7ca4 100644
--- a/pkgs/development/python-modules/requests-hardened/default.nix
+++ b/pkgs/development/python-modules/requests-hardened/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.0,<0.12.0" "uv_build>=0.11.0"
+  '';
+
   pythonImportsCheck = [ "requests_hardened" ];
 
   meta = {
