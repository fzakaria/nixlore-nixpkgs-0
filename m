From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qmic: init at 1.0
Date: Sun, 16 Nov 2025 15:48:32 +0000
Message-ID: <462279.patch.d5a1a1e23969@nixpkgs.nixlore.dev>
In-Reply-To: <462279@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279/commits/d5a1a1e239698a24a234c68ff6e93d3af80c8d5d
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmic/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/qm/qmic/package.nix

diff --git a/pkgs/by-name/qm/qmic/package.nix b/pkgs/by-name/qm/qmic/package.nix
new file mode 100644
index 000000000000..16c8d6b7bcd0
--- /dev/null
+++ b/pkgs/by-name/qm/qmic/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmic";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "qmic";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-0/mIg98pN66ZaVsQ6KmZINuNfiKvdEHMsqDx0iciF8w=";
+  };
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewcroughan ];
+    description = "QMI IDL compiler";
+    homepage = "https://github.com/andersson/qmic";
+    license = licenses.bsd3;
+    platforms = platforms.aarch64;
+  };
+})
