From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mmproxy: init at 2.3.0
Date: Tue, 02 Dec 2025 23:37:35 +0000
Message-ID: <467308.patch.32f4402f131b@nixpkgs.nixlore.dev>
In-Reply-To: <467308@nixpkgs.nixlore.dev>
References: <467308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467308/commits/32f4402f131b3e4b8e9b4fc04f0e38de61783e9d
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mmproxy/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/go/go-mmproxy/package.nix

diff --git a/pkgs/by-name/go/go-mmproxy/package.nix b/pkgs/by-name/go/go-mmproxy/package.nix
new file mode 100644
index 000000000000..7f16dd32bd4c
--- /dev/null
+++ b/pkgs/by-name/go/go-mmproxy/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-mmproxy";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "kzemek";
+    repo = "go-mmproxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9OGHK01ZE/Jc+KhSWpq2fOxXfVjpsya14sveKRtm7f8=";
+  };
+
+  vendorHash = null;
+
+  # tests need network access
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/kzemek/go-mmproxy";
+    description = "A faster & stable implementation of mmproxy";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ daimond113 ];
+    mainProgram = "go-mmproxy";
+  };
+})
