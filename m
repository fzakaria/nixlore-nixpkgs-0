From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaway: init at 0.63.7
Date: Sun, 15 Feb 2026 12:13:37 +0000
Message-ID: <490648.patch.591a9694eab1@nixpkgs.nixlore.dev>
In-Reply-To: <490648@nixpkgs.nixlore.dev>
References: <490648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490648/commits/591a9694eab10d30d77c585fb5e699f17034572c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightweight DNS sinkhole written in Go with a modern dashboard
client

https://github.com/pommee/goaway
---
 pkgs/by-name/go/goaway/package.nix | 99 ++++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/go/goaway/package.nix

diff --git a/pkgs/by-name/go/goaway/package.nix b/pkgs/by-name/go/goaway/package.nix
new file mode 100644
index 000000000000..edbbd99ac19b
--- /dev/null
+++ b/pkgs/by-name/go/goaway/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeWrapper,
+  net-tools,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  stdenvNoCC,
+}:
+
+let
+  version = "0.63.7";
+
+  src = fetchFromGitHub {
+    owner = "pommee";
+    repo = "goaway";
+    tag = "v${version}";
+    hash = "sha256-XNjp9fSMu5AdLnFNsh7Lrf1J06sPZPjvlNFkDa1QDJQ=";
+  };
+
+  goaway-web = stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "goaway-web";
+    inherit version src;
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      sourceRoot = "${finalAttrs.src.name}/client";
+      fetcherVersion = 1;
+      hash = "sha256-cJLJMJNDPr73w5IiB1/zIloIdsUhqI+o/JqoKNwNweI=";
+    };
+
+    pnpmRoot = "client";
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      pnpm -C client build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r client/dist $out
+
+      runHook postInstall
+    '';
+
+  });
+in
+buildGo126Module (finalAttrs: {
+  pname = "goaway";
+  inherit
+    version
+    src
+    goaway-web
+    ;
+
+  vendorHash = "sha256-QgacBw+kpGdv8fAPQyndrHTxY1JrxFRf2qCS7etjNfw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.src.tag}"
+    "-X=main.commit=${finalAttrs.src.tag}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  preBuild = ''
+    rm -rf client/dist
+    cp -r ${goaway-web} client/dist
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/goaway \
+     --prefix PATH : $out/bin:${lib.makeBinPath [ net-tools ]}
+  '';
+
+  meta = {
+    description = "Lightweight DNS sinkhole written in Go with a modern dashboard client";
+    homepage = "https://github.com/pommee/goaway";
+    changelog = "https://github.com/pommee/goaway/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "goaway";
+  };
+})
