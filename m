From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] small: init at 0.2.2
Date: Fri, 30 Jan 2026 13:10:27 +0000
Message-ID: <485318.patch.5f0a2db66020@nixpkgs.nixlore.dev>
In-Reply-To: <485318@nixpkgs.nixlore.dev>
References: <485318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485318/commits/5f0a2db660206328aa49c5b234056325a5546e9b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/small/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sm/small/package.nix

diff --git a/pkgs/by-name/sm/small/package.nix b/pkgs/by-name/sm/small/package.nix
new file mode 100644
index 000000000000..0686097192dd
--- /dev/null
+++ b/pkgs/by-name/sm/small/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "small";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "alandefreitas";
+    repo = "small";
+    tag = "v${version}";
+    hash = "sha256-+aPieFls2u2A57CKQz/q+ZqGjNyscDlWDryAp3VM1Lk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/alandefreitas/small";
+    description = "C++ small containers";
+    license = with lib.licenses; [ boost ];
+    maintainers = with lib.maintainers; [ nyanloutre ];
+  };
+}
