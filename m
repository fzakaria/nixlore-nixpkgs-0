From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openocd-adi: init at 0.12.0-1.3.1-1
Date: Thu, 21 May 2026 13:32:08 +0000
Message-ID: <522658.patch.87c3e4487570@nixpkgs.nixlore.dev>
In-Reply-To: <522658@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658/commits/87c3e4487570ce5ffd88bf1a5e30618125c18b82
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openocd-adi/package.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/openocd-adi/package.nix

diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
new file mode 100644
index 000000000000..018d9552e39c
--- /dev/null
+++ b/pkgs/by-name/op/openocd-adi/package.nix
@@ -0,0 +1,30 @@
+{
+  openocd,
+  autoreconfHook,
+  lib,
+  fetchFromGitHub,
+}:
+
+openocd.overrideAttrs (old: {
+  pname = "openocd-adi";
+  version = "0.12.0-1.3.1-1";
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "openocd";
+    tag = "0.12.0-1.3.1-1";
+    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
+    # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
+    # this works out as one of the submodule sources seems to be flakey.
+    fetchSubmodules = false;
+  };
+  nativeBuildInputs = old.nativeBuildInputs ++ [
+    autoreconfHook
+  ];
+  meta = openocd.meta // {
+    description = "ADI fork of OpenOCD";
+    homepage = "https://github.com/analogdevicesinc/openocd";
+    maintainers = with lib.maintainers; [
+      aiyion
+    ];
+  };
+})
