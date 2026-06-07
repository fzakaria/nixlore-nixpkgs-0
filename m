From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seqhasher: init at 1.2.0
Date: Sun, 07 Jun 2026 11:59:01 +0000
Message-ID: <529114.patch.f9f8b12f9170@nixpkgs.nixlore.dev>
In-Reply-To: <529114@nixpkgs.nixlore.dev>
References: <529114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529114/commits/f9f8b12f9170c5d7a81935c0b94111f2e3166446
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seqhasher/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/se/seqhasher/package.nix

diff --git a/pkgs/by-name/se/seqhasher/package.nix b/pkgs/by-name/se/seqhasher/package.nix
new file mode 100644
index 000000000000..4830b58468f2
--- /dev/null
+++ b/pkgs/by-name/se/seqhasher/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "seqhasher";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vmikk";
+    repo = "seqhasher";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-zMMEfA8akh1i1518AkJcd/BIdS7/vRfHjmKTkvVFfDg=";
+  };
+
+  vendorHash = "sha256-Ix3mIwVw4KcD1rKdOiHxfiuk82okJZom2gy6E88DyKI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool for hashing individual sequences in FASTA/FASTQ files";
+    homepage = "https://github.com/vmikk/seqhasher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
