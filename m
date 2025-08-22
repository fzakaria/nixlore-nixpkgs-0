From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tango-idl: init at 6.0.4
Date: Fri, 22 Aug 2025 17:00:33 +0000
Message-ID: <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
In-Reply-To: <435928@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928/commits/6aceebd8147af85e9fd446967846be688b61f59d
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ta/tango-idl/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ta/tango-idl/package.nix

diff --git a/pkgs/by-name/ta/tango-idl/package.nix b/pkgs/by-name/ta/tango-idl/package.nix
new file mode 100644
index 000000000000..3c470b6bae46
--- /dev/null
+++ b/pkgs/by-name/ta/tango-idl/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  cmake,
+}:
+stdenv.mkDerivation rec {
+  pname = "tango-idl";
+  version = "6.0.4";
+
+  src = fetchFromGitLab {
+    owner = "tango-controls";
+    repo = "tango-idl";
+    tag = version;
+    hash = "sha256-etXjey4X5mNCHLtu3TyQv0S9uP4BSfZVNN8YDc/fp68=";
+  };
+
+  patches = [
+    # corresponds to PR https://gitlab.com/tango-controls/tango-idl/-/merge_requests/31/
+    (fetchpatch {
+      url = "https://gitlab.com/tango-controls/tango-idl/-/commit/8fd75a4079bf96544697f7783c2de0027d030b8e.patch";
+      hash = "sha256-2NMfHakoHzxnYqxVDvH2LnEtLe8S8K88prT9AAs95MA=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Tango CORBA IDL file";
+    homepage = "https://gitlab.com/tango-controls/tango-idl";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.gilice ];
+  };
+}
