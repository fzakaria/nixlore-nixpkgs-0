From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otelgen: init at 0.5.2
Date: Sat, 18 Oct 2025 20:07:56 +0000
Message-ID: <453310.patch.20de4388c9b8@nixpkgs.nixlore.dev>
In-Reply-To: <453310@nixpkgs.nixlore.dev>
References: <453310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453310/commits/20de4388c9b8f33b2137c92c99b919e085206f8f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otelgen/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ot/otelgen/package.nix

diff --git a/pkgs/by-name/ot/otelgen/package.nix b/pkgs/by-name/ot/otelgen/package.nix
new file mode 100644
index 000000000000..d3740f895ecd
--- /dev/null
+++ b/pkgs/by-name/ot/otelgen/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "otelgen";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "krzko";
+    repo = "otelgen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7VsWlOvsO+UC5GWunE9O/lMfh5BzXlXOAUOlKTlA0VI=";
+  };
+
+  vendorHash = "sha256-CJerNjXZSJ54FoNeKbvJGFjbFcSpnztUXa4o65YdcOY=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.tag}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to generate synthetic OpenTelemetry logs, metrics and traces using OTLP (gRPC and HTTP)";
+    homepage = "https://github.com/krzko/otelgen";
+    changelog = "https://github.com/krzko/otelgen/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "otelgen";
+  };
+})
