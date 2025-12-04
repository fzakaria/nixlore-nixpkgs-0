From: "Mate Gabri" <iam@theguy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-values-schema-json: init at 2.3.1
Date: Thu, 04 Dec 2025 00:30:09 +0000
Message-ID: <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
In-Reply-To: <467659@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659/commits/bbb65f0656df0c738c0f4fb9103694e5ee89423e
X-GitHub-Login: ScOut3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update
pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/maintainer-list.nix               |  6 +++
 .../cluster/helm/plugins/default.nix          |  2 +
 .../helm/plugins/helm-values-schema-json.nix  | 45 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3c6fe29eb87..b598bbe1217b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23833,6 +23833,12 @@
     githubId = 526260;
     name = "Scott Stephens";
   };
+  scout3r = {
+    email = "iam@theguy.io";
+    github = "scout3r";
+    githubId = 18079;
+    name = "Mate Gabri";
+  };
   scraptux = {
     email = "git@thomasjasny.de";
     github = "scraptux";
diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index ebb1f42cedcf..22b83afdf6c3 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -18,4 +18,6 @@
   helm-schema = callPackage ./helm-schema.nix { };
 
   helm-unittest = callPackage ./helm-unittest.nix { };
+
+  helm-values-schema-json = callPackage ./helm-values-schema-json.nix { };
 }
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
new file mode 100644
index 000000000000..7e9496358a3f
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
@@ -0,0 +1,45 @@
+{
+ buildGoModule,
+ fetchFromGitHub,
+ lib,
+}:
+
+buildGoModule rec {
+  pname = "helm-values-schema-json";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "losisin";
+    repo = "helm-values-schema-json";
+    tag = "v${version}";
+    hash = "sha256-F4tfPZnvvagWEO25JOjtYPYDn+8k6sRH0k1UvHIQRzg=";
+  };
+
+  vendorHash = "sha256-2HnbASIZqOPM9WOlZeEQKYbkBHXBjV0JaeKKYAAwQ3w=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/losisin/helm-values-schema-json/v2/cmd.Version=${version}"
+  ];
+
+  # NOTE: Remove the install and upgrade hooks.
+  postPatch = ''
+    sed -i '/^hooks:/,+2 d' plugin.yaml
+  '';
+
+  postInstall = ''
+    install -dm755 $out/helm-schema
+    mv $out/bin $out/helm-schema/
+    mv $out/helm-schema/bin/{helm-values-schema-json,../schema}
+    install -m644 -Dt $out/helm-schema plugin.yaml
+    install -m644 -Dt $out/helm-schema plugin.complete
+  '';
+
+  meta = {
+    description = "Helm plugin for generating values.schema.json from multiple values files";
+    homepage = "https://github.com/losisin/helm-values-schema-json";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scout3r ];
+  };
+}
