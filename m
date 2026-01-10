From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cog: init at 0.0.46
Date: Sat, 10 Jan 2026 15:27:06 +0000
Message-ID: <478752.patch.072a4512b572@nixpkgs.nixlore.dev>
In-Reply-To: <478752@nixpkgs.nixlore.dev>
References: <478752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478752/commits/072a4512b572cfe28aee141155b4ead52af16495
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cog/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/cog/package.nix

diff --git a/pkgs/by-name/co/cog/package.nix b/pkgs/by-name/co/cog/package.nix
new file mode 100644
index 000000000000..21d98dcdb240
--- /dev/null
+++ b/pkgs/by-name/co/cog/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  cog,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "cog";
+  version = "0.0.46";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "cog";
+    tag = "v${version}";
+    hash = "sha256-sxZdldloFSWSRfilTuqrpMTJ3LvSLHyt5ifyZyG1Pbk=";
+  };
+
+  vendorHash = "sha256-GeJPE0UrXWYAG7G6azMYqMdq8b3dDFmJOfEY1JilzcI=";
+
+  subPackages = [ "cmd/cli" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  passthru.tests.version = testers.testVersion { package = cog; };
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    mv $out/bin/cli $out/bin/cog
+  '';
+
+  meta = {
+    changelog = "https://github.com/grafana/cog/releases/tag/v${version}";
+    description = "Grafana's code generation tool";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/grafana/cog";
+    maintainers = [
+      lib.maintainers.zebradil
+    ];
+    mainProgram = "cog";
+  };
+}
