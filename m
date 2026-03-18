From: =?utf-8?q?Paul_T=C3=B6tterman?= <paul.totterman@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshsrv: init at 1.0.2
Date: Wed, 18 Mar 2026 09:30:36 +0000
Message-ID: <500975.patch.513d15eafff7@nixpkgs.nixlore.dev>
In-Reply-To: <500975@nixpkgs.nixlore.dev>
References: <500975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500975/commits/513d15eafff741eed019bd73a4a6e1e52b0578ae
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshsrv/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshsrv/package.nix

diff --git a/pkgs/by-name/ss/sshsrv/package.nix b/pkgs/by-name/ss/sshsrv/package.nix
new file mode 100644
index 000000000000..811c8b19667b
--- /dev/null
+++ b/pkgs/by-name/ss/sshsrv/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sshsrv";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Crosse";
+    repo = "sshsrv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-lNt5ftvhNYGeFo0w4Pzj3o3EXzTAVAOPdSGXNSQY9aw=";
+  };
+
+  vendorHash = "sha256-snqiThNkQfNJGbpFnOf4ab8oRFzW1NAChFmALUTCzEY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Connect to SSH servers using DNS SRV records";
+    homepage = "https://github.com/Crosse/sshsrv";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ ptman ];
+    mainProgram = "sshsrv";
+  };
+})
