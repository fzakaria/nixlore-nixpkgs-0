From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octokit-graphql-schema: init at 15.26.1
Date: Mon, 14 Sep 2026 13:56:13 +0000
Message-ID: <563219.patch.c917e2cb4dbd@nixpkgs.nixlore.dev>
In-Reply-To: <563219@nixpkgs.nixlore.dev>
References: <563219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563219/commits/c917e2cb4dbd6c02f93a80042482542f73fb58ba
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oc/octokit-graphql-schema/package.nix     | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/oc/octokit-graphql-schema/package.nix

diff --git a/pkgs/by-name/oc/octokit-graphql-schema/package.nix b/pkgs/by-name/oc/octokit-graphql-schema/package.nix
new file mode 100644
index 000000000000..99de569e9118
--- /dev/null
+++ b/pkgs/by-name/oc/octokit-graphql-schema/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "octokit-graphql-schema";
+  version = "15.26.1";
+
+  src = fetchFromGitHub {
+    owner = "octokit";
+    repo = "graphql-schema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3T5Rv7N+0lPqsRomSaf+GphP1A6Ft+Lu8gOYvZGxaD8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 schema.graphql schema.json -t "$out/share/octokit-graphql-schema"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    graphql = "${finalAttrs.finalPackage}/share/octokit-graphql-schema/schema.graphql";
+    json = "${finalAttrs.finalPackage}/share/octokit-graphql-schema/schema.json";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "GitHub’s GraphQL Schema";
+    longDescription = ''
+      GitHub's public GraphQL schema, ready for consumption by other packages,
+      obtained from the source of the `@octokit/graphql-schema` npm package.
+    '';
+    homepage = "https://github.com/octokit/graphql-schema";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mightyiam ];
+    platforms = lib.platforms.all;
+  };
+})
