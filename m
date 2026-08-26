From: "Jonas Baethke" <jonasb@post.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termdir: init at 0.14.0
Date: Wed, 26 Aug 2026 21:08:59 +0000
Message-ID: <556829.patch.d0eb6b814265@nixpkgs.nixlore.dev>
In-Reply-To: <556829@nixpkgs.nixlore.dev>
References: <556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556829/commits/d0eb6b814265769188347dee847a3928ce606119
X-GitHub-Login: t4ce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++++
 pkgs/by-name/te/termdir/package.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/te/termdir/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba3ae502d07c..2f4409932bd9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28023,6 +28023,12 @@
     githubId = 5991987;
     name = "Alexander Sosedkin";
   };
+  t4ce = {
+    email = "jonasb@post.com";
+    github = "t4ce";
+    githubId = 7328864;
+    name = "Jonas Baethke";
+  };
   t4ccer = {
     email = "t4ccer@gmail.com";
     github = "t4ccer";
diff --git a/pkgs/by-name/te/termdir/package.nix b/pkgs/by-name/te/termdir/package.nix
new file mode 100644
index 000000000000..830367eb6e50
--- /dev/null
+++ b/pkgs/by-name/te/termdir/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "termdir";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "t4ce";
+    repo = "texplo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E6KFkMra90APBF/UoSP3oUWGYE6+5tAaW43PVxB8y20=";
+  };
+
+  cargoHash = "sha256-Ah1aNeuVKFaSEaDbF23SSXKuksBwvpcM9GkgHqK2/BA=";
+
+  meta = {
+    description = "Fast terminal directory explorer";
+    homepage = "https://github.com/t4ce/texplo";
+    changelog = "https://github.com/t4ce/texplo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.t4ce ];
+    mainProgram = "td";
+    platforms = lib.platforms.unix;
+  };
+})
