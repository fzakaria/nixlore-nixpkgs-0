From: "Mohammed" <88824957+m7medVision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lazycommit: init at 1.4.0
Date: Fri, 30 Jan 2026 15:32:21 +0000
Message-ID: <485372.patch.9182c43b961d@nixpkgs.nixlore.dev>
In-Reply-To: <485372@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372/commits/9182c43b961d2de67db3f7ad9d74e12407e60b4f
X-GitHub-Login: m7medVision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycommit/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/la/lazycommit/package.nix

diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
new file mode 100644
index 000000000000..14cdfb983115
--- /dev/null
+++ b/pkgs/by-name/la/lazycommit/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  lazycommit,
+  testers,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "lazycommit";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "m7medvision";
+    repo = "lazycommit";
+    tag = "v${version}";
+    hash = "sha256-DD3DXTev8WHNkAYDrPY2PISuA8WwKuK0GCLebpn01Rg=";
+  };
+
+  vendorHash = "sha256-4OPCUWXxsAnzxsqZPHhjvhxQQf5Knm7nGqrdjH4I4YY=";
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-X main.version=${version}"
+    "-X main.buildSource=nix"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Simple cli for genrate git commits";
+    homepage = "https://github.com/m7medvision/lazycommit";
+    changelog = "https://github.com/m7medvision/lazycommit/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Br1ght0ne
+      equirosa
+      khaneliman
+      starsep
+      sigmasquadron
+    ];
+    mainProgram = "lazycommit";
+  };
+}
