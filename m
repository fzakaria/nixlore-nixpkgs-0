From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piko: init at 0.10.0
Date: Wed, 12 Nov 2025 08:10:04 +0000
Message-ID: <460880.patch.5d1508cf5b41@nixpkgs.nixlore.dev>
In-Reply-To: <460880@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880/commits/5d1508cf5b41a180a3aa48e76ff9a170869e0eee
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piko/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pi/piko/package.nix

diff --git a/pkgs/by-name/pi/piko/package.nix b/pkgs/by-name/pi/piko/package.nix
new file mode 100644
index 000000000000..56016afed8dc
--- /dev/null
+++ b/pkgs/by-name/pi/piko/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "piko";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "andydunstall";
+    repo = "piko";
+    tag = "v${version}";
+    hash = "sha256-fOdPtPeUKHw0e//PrvqvwhjGpYB4C7x0tGJckVRBEkQ=";
+  };
+
+  vendorHash = "sha256-fDhG1YeuoAw+wkrPRUONW0Sb/aPzwFDMmLadOefxVsw=";
+
+  ldflags = [
+    "-X github.com/andydunstall/piko/pkg/build.Version=${version}"
+  ];
+
+  meta = {
+    description = "Open-source alternative to Ngrok, designed to serve production traffic and be simple to host (particularly on Kubernetes)";
+    homepage = "https://github.com/andydunstall/piko";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ echoz ];
+    mainProgram = "piko";
+  };
+}
