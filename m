From: "Rui Jiang" <me@ruijiang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noxdir: init at 0.9.0
Date: Thu, 25 Sep 2025 04:05:33 +0000
Message-ID: <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
In-Reply-To: <445937@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937/commits/75db06847d30bf45e5247ca43368e06b84e034dd
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noxdir/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/no/noxdir/package.nix

diff --git a/pkgs/by-name/no/noxdir/package.nix b/pkgs/by-name/no/noxdir/package.nix
new file mode 100644
index 000000000000..63ecf399ea8d
--- /dev/null
+++ b/pkgs/by-name/no/noxdir/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "noxdir";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "crumbyte";
+    repo = "noxdir";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sy94J+97fxg0t/GTSLzJQMDcQtOCQeo8TCTT8G4p6wY=";
+  };
+
+  vendorHash = "sha256-uRJP21bJ8NlJ0qOG81Gax9LJ+HdPfxLKj1Jjzbweync=";
+
+  checkPhase = ''
+    runHook preCheck
+    go test -v -buildvcs -race ./...
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Terminal utility for visualizing file system usage";
+    homepage = "https://github.com/crumbyte/noxdir";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ruiiiijiiiiang ];
+    mainProgram = "noxdir";
+  };
+})
