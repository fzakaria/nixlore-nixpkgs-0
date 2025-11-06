From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqcscan: init 0.7.0-dev
Date: Thu, 06 Nov 2025 23:55:07 +0000
Message-ID: <459310.patch.a34630ce7f9a@nixpkgs.nixlore.dev>
In-Reply-To: <459310@nixpkgs.nixlore.dev>
References: <459310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459310/commits/a34630ce7f9a7dd91514c5ef543f0ea31731a7b6
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pqcscan/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pq/pqcscan/package.nix

diff --git a/pkgs/by-name/pq/pqcscan/package.nix b/pkgs/by-name/pq/pqcscan/package.nix
new file mode 100644
index 000000000000..535bd953f574
--- /dev/null
+++ b/pkgs/by-name/pq/pqcscan/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  runCommand,
+  pqcscan,
+  jq,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pqcscan";
+  version = "0.7.0-dev";
+
+  src = fetchFromGitHub {
+    owner = "anvilsecure";
+    repo = "pqcscan";
+    rev = "7f30a649e31124f9cc2d746c25c26aec47d47b91"; # Oct 2025
+    hash = "sha256-u6zvEPW4g0Pug0McNEOjr5LHG1VeSo9VBOtkV+ZN9JA=";
+  };
+
+  cargoHash = "sha256-Itx1+ekxNBra5DB4H3qqLu4R5dgE5UsAMaWX2oTXIAM=";
+
+  passthru = {
+    tests.simple = runCommand "${finalAttrs.pname}-test" { } ''
+      mkdir -p $out
+      # does not require a server to be running to create json
+      ${pqcscan}/bin/pqcscan ssh-scan -t "169.254.0.1:22" -o $out/result.json
+      if ${jq}/bin/jq -e '.results' -r $out/result.json &> /dev/null
+      then
+        echo "Test succeeded"
+      else
+        echo "Test failed"
+        exit 1
+      fi
+    '';
+  };
+
+  meta = with lib; {
+    description = "Post-Quantum Cryptography Scanner";
+    homepage = "https://github.com/anvilsecure/pqcscan";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.heywoodlh ];
+    mainProgram = "pqcscan";
+  };
+})
