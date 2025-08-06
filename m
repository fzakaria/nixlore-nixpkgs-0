From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] ansible: add jmespath by default
Date: Wed, 06 Aug 2025 11:23:42 +0000
Message-ID: <431422.patch.335e728d192a@nixpkgs.nixlore.dev>
In-Reply-To: <431422@nixpkgs.nixlore.dev>
References: <431422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431422/commits/335e728d192a23f06512ac94be9f962d47641daf
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9d7e1665f68862538e72c8cee629483ab01fee4)
---
 pkgs/development/python-modules/ansible/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index b0e18f9b292b..03e75b1e428f 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  jmespath,
   jsonschema,
   jxmlease,
   ncclient,
@@ -63,6 +64,10 @@ buildPythonPackage {
       xmltodict
       # ansible.windows
 
+      # Default ansible collections dependencies
+      # community.general
+      jmespath
+
       # lots of collections with dedicated requirements.txt and pyproject.toml files,
       # add the dependencies for the collections you need conditionally and install
       # ansible using overrides to enable the collections you need.
