From: "Luiz Henrique Rapatao" <rapatao@rapatao.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md2: init at 0.3.0
Date: Mon, 29 Jun 2026 20:34:06 +0000
Message-ID: <536794.patch.ba821e60765a@nixpkgs.nixlore.dev>
In-Reply-To: <536794@nixpkgs.nixlore.dev>
References: <536794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536794/commits/ba821e60765a1de8540f27312924ffea5747c2dd
X-GitHub-Login: rapatao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  6 ++++++
 pkgs/by-name/md/md2/package.nix | 34 +++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/md/md2/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 115673728d0b..c154f2a30747 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23113,6 +23113,12 @@
     github = "ranidspace";
     githubId = 56847308;
   };
+  rapatao = {
+    name = "Luiz H. Rapatão";
+    email = "rapatao@rapatao.com";
+    github = "rapatao";
+    githubId = 8259329;
+  };
   raphaelr = {
     email = "raphael-git@tapesoftware.net";
     matrix = "@raphi:tapesoftware.net";
diff --git a/pkgs/by-name/md/md2/package.nix b/pkgs/by-name/md/md2/package.nix
new file mode 100644
index 000000000000..581a77362a9d
--- /dev/null
+++ b/pkgs/by-name/md/md2/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "md2";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rapatao";
+    repo = "md2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H3X1u4BQ1dKZ/qdfjjrRWhPKGh5dGUK3raPrjTek8Qo=";
+  };
+
+  vendorHash = "sha256-6ZFEs7zWAVFTJ08UPEt3cAw8VRiEOjbtEEByI7E4UaU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Convert markdown files to PDF, HTML, and text";
+    homepage = "https://github.com/rapatao/md2";
+    license = lib.licenses.mit;
+    mainProgram = "md2";
+    maintainers = with lib.maintainers; [ rapatao ];
+  };
+})
