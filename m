From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-registry: fix build failure
Date: Fri, 23 Oct 2026 03:44:01 +0000
Message-ID: <577648.patch.3fa699a83b19@nixpkgs.nixlore.dev>
In-Reply-To: <577648@nixpkgs.nixlore.dev>
References: <577648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577648/commits/3fa699a83b19ac5a9cfeda6b4031415edaad0c27
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* upstream hardcodes incorrect version in releases, simply patch this
  line --
  https://github.com/williballenthin/python-registry/blob/master/Registry/__init__.py#L18
  -- with `version`

Resolves: #577645
---
 pkgs/development/python-modules/python-registry/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-registry/default.nix b/pkgs/development/python-modules/python-registry/default.nix
index 0a4254524c74..0743166617fc 100644
--- a/pkgs/development/python-modules/python-registry/default.nix
+++ b/pkgs/development/python-modules/python-registry/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-OgRPcyx+NJnbtETMakUT0p8Pb0Qfzgj+qvWtmJksnT8=";
   };
 
+  postPatch = ''
+    substituteInPlace Registry/__init__.py \
+      --replace-fail '1.3.1' '${version}'
+  '';
+
   pythonRemoveDeps = [ "enum-compat" ];
 
   build-system = [ setuptools ];
