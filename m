From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pspy: init at 1.2.1
Date: Thu, 27 Nov 2025 14:31:59 +0000
Message-ID: <465624.patch.f42829a8f34e@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624/commits/f42829a8f34e8d6cf3f101c11cb8c01ed5665f1e
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pspy/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ps/pspy/package.nix

diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
new file mode 100644
index 000000000000..8e134fe25dc1
--- /dev/null
+++ b/pkgs/by-name/ps/pspy/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pspy";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "DominicBreuker";
+    repo = "pspy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7R4Tp0Q7wjAuTDukiehtRZOcTABr0YTnvrod9Jdwjok=";
+  };
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # the various TestStart* tests defined in $src/internal/pspy/pspy_test.go
+  # can in rare cases hit a race condition
+  # ("Did not get message in time" or "Wrong message")
+  checkFlags = [ "-skip=^TestStart" ];
+
+  vendorHash = "sha256-mgAsy2ufMDNpeCXG/cZ10zdmzFoGfcpCzPWIABnvJWU=";
+
+  meta = with lib; {
+    description = "Monitor linux processes without root permissions";
+    homepage = "https://github.com/DominicBreuker/pspy";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ eleonora ];
+    mainProgram = "pspy";
+  };
+})
