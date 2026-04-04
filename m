From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snid: init at 0.4.0
Date: Sat, 04 Apr 2026 09:50:06 +0000
Message-ID: <506555.patch.c9b78cdb37b7@nixpkgs.nixlore.dev>
In-Reply-To: <506555@nixpkgs.nixlore.dev>
References: <506555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506555/commits/c9b78cdb37b72fa6f84692e710d61f6b682ec41a
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snid/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sn/snid/package.nix

diff --git a/pkgs/by-name/sn/snid/package.nix b/pkgs/by-name/sn/snid/package.nix
new file mode 100644
index 000000000000..1ae9e9a66300
--- /dev/null
+++ b/pkgs/by-name/sn/snid/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "snid";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "AGWA";
+    repo = "snid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-syKEtG/B1Yy0BAQqlR6o4uIRSwCnFOBsPpV4arqO/I4=";
+  };
+
+  vendorHash = "sha256-cVarG6Tx4yWpZE5BLZsMtLV9LF1lsiFfIXxhYiNjQlY=";
+
+  meta = {
+    description = "Zero config TLS proxy server that uses SNI";
+    homepage = "https://github.com/AGWA/snid";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomfitzhenry ];
+    mainProgram = "snid";
+  };
+})
