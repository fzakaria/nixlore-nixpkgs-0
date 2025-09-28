From: "Marvin Ludwig" <kontakt@marvinludwig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloodhound-ce-python: init at 1.8.0
Date: Sun, 28 Sep 2025 09:10:15 +0000
Message-ID: <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
In-Reply-To: <446861@nixpkgs.nixlore.dev>
References: <446861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446861/commits/1aea88a2a33b9f452abde27d1a1c6c74d12d575a
X-GitHub-Login: Marv963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bl/bloodhound-ce-python/package.nix       | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bl/bloodhound-ce-python/package.nix

diff --git a/pkgs/by-name/bl/bloodhound-ce-python/package.nix b/pkgs/by-name/bl/bloodhound-ce-python/package.nix
new file mode 100644
index 000000000000..95ad45b0222e
--- /dev/null
+++ b/pkgs/by-name/bl/bloodhound-ce-python/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchPypi,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "bloodhound-ce-py";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "bloodhound_ce";
+    hash = "sha256-9mPWGB4qGrjenVeUgBFmLipHiA2MrKm4U2mn767ROnA=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    dnspython
+    impacket
+    ldap3
+    pycryptodome
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "bloodhound" ];
+
+  meta = {
+    description = "Python based ingestor for BloodHound (Community Edition), based on Impacket";
+    mainProgram = "bloodhound-ce-python";
+    homepage = "https://github.com/dirkjanm/BloodHound.py/tree/bloodhound-ce";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marv963 ];
+  };
+}
