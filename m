From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] act3: init at 2.0.0
Date: Sun, 22 Feb 2026 14:11:26 +0000
Message-ID: <493037.patch.0f3a90f851f5@nixpkgs.nixlore.dev>
In-Reply-To: <493037@nixpkgs.nixlore.dev>
References: <493037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493037/commits/0f3a90f851f5af67095db6e55b574d4516ba20c0
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ac/act3/package.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>

Update pkgs/by-name/ac/act3/package.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>

Update pkgs/by-name/ac/act3/package.nix

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ac/act3/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ac/act3/package.nix

diff --git a/pkgs/by-name/ac/act3/package.nix b/pkgs/by-name/ac/act3/package.nix
new file mode 100644
index 000000000000..cae288ba7d30
--- /dev/null
+++ b/pkgs/by-name/ac/act3/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "act3";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "dhth";
+    repo = "act3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GE9f4hm+R4G4NCqdPN6h5MTZqMVLkrdMnc20bOZGcu4=";
+  };
+
+  vendorHash = "sha256-+WSWlmxQTryLrpeloYdupyMibsgFYpjSuDvW+if3IHE=";
+
+  meta = {
+    description = "Glance at the last 3 runs of your GitHub Actions workflows";
+    homepage = "https://tools.dhruvs.space/act3/";
+    downloadPage = "https://github.com/dhth/act3";
+    changelog = "https://github.com/dhth/act3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
