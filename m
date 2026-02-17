From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] beyla: init at 2.8.5
Date: Tue, 17 Feb 2026 23:27:46 +0000
Message-ID: <491544.patch.b194cf6eb5d6@nixpkgs.nixlore.dev>
In-Reply-To: <491544@nixpkgs.nixlore.dev>
References: <491544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491544/commits/b194cf6eb5d69645013668c4058a6e746d8728fe
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++
 pkgs/by-name/be/beyla/package.nix | 59 +++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/be/beyla/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78d533137616..6a467a11ad4a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7513,6 +7513,12 @@
     githubId = 1847524;
     name = "Evan Stoll";
   };
+  evanlhatch = {
+    email = "evan@evanhatch.com";
+    github = "evanlhatch";
+    githubId = 44220750;
+    name = "Evan Hatch";
+  };
   evanrichter = {
     email = "evanjrichter@gmail.com";
     github = "evanrichter";
diff --git a/pkgs/by-name/be/beyla/package.nix b/pkgs/by-name/be/beyla/package.nix
new file mode 100644
index 000000000000..ec54ddac8286
--- /dev/null
+++ b/pkgs/by-name/be/beyla/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libbpf,
+  elfutils,
+  zlib,
+  pkg-config,
+}:
+buildGoModule (finalAttrs: {
+  pname = "beyla";
+  version = "2.8.5";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "beyla";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JX2zUZHLZEdOyMDpPjWg66tjMQdC6lXWAQuifI0TTSY=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = null;
+
+  subPackages = ["cmd/beyla"];
+
+  nativeBuildInputs = [pkg-config];
+
+  buildInputs = [
+    libbpf
+    elfutils
+    zlib
+  ];
+
+  env.CGO_ENABLED = "1";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # Tests require kernel with eBPF enabled
+  doCheck = false;
+
+  meta = {
+    description = "eBPF-based auto-instrumentation for OpenTelemetry and Prometheus";
+    longDescription = ''
+      Beyla is a vendor agnostic, eBPF-based, OpenTelemetry/Prometheus application
+      auto-instrumentation tool. eBPF is used to automatically inspect application
+      executables and the OS networking layer, allowing capture of essential
+      application observability events for HTTP/S and gRPC services.
+    '';
+    homepage = "https://github.com/grafana/beyla";
+    changelog = "https://github.com/grafana/beyla/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [evanlhatch];
+    mainProgram = "beyla";
+    platforms = lib.platforms.linux;
+  };
+})
