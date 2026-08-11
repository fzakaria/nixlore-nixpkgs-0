From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtpdoor-scan: init at 0.1
Date: Tue, 11 Aug 2026 14:58:42 +0000
Message-ID: <551521.patch.8a99adf750b7@nixpkgs.nixlore.dev>
In-Reply-To: <551521@nixpkgs.nixlore.dev>
References: <551521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551521/commits/8a99adf750b794cfa28dc1e5dc05f8838b9eee79
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtpdoor-scan/package.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtpdoor-scan/package.nix

diff --git a/pkgs/by-name/gt/gtpdoor-scan/package.nix b/pkgs/by-name/gt/gtpdoor-scan/package.nix
new file mode 100644
index 000000000000..342c2dac7559
--- /dev/null
+++ b/pkgs/by-name/gt/gtpdoor-scan/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gtpdoor-scan";
+  version = "0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "haxrob";
+    repo = "gtpdoor-scan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jVF37FzrdkPe7C7pvj73vxHWDJcxiH5UekaM42RNOEg=";
+  };
+
+  vendorHash = "sha256-SSVz4WMi0MCeXkinhiLzyWn3UEmDk+3WwyVkFwAHbzI=";
+
+  buildInputs = [ libpcap ];
+
+  meta = {
+    description = "Network scanner to scan for hosts infected with the GTPDOOR malware";
+    homepage = "https://github.com/haxrob/gtpdoor-scan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
