From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dissect-target: disable under Python 3.14
Date: Thu, 08 Jan 2026 23:15:30 +0000
Message-ID: <478225.patch.b87deae44831@nixpkgs.nixlore.dev>
In-Reply-To: <478225@nixpkgs.nixlore.dev>
References: <478225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478225/commits/b87deae448312c11d232bcf9fca6d23bcf2bbc9f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-target/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-target/default.nix b/pkgs/development/python-modules/dissect-target/default.nix
index 9a81ca85a4bd..b8da32ecded7 100644
--- a/pkgs/development/python-modules/dissect-target/default.nix
+++ b/pkgs/development/python-modules/dissect-target/default.nix
@@ -34,6 +34,7 @@
   paho-mqtt,
   pycryptodome,
   pytestCheckHook,
+  pythonAtLeast,
   ruamel-yaml,
   setuptools,
   setuptools-scm,
@@ -55,6 +56,8 @@ buildPythonPackage rec {
     fetchLFS = true;
   };
 
+  disabled = pythonAtLeast "3.14";
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "flow.record~=" "flow.record>="
