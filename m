From: "n0Va" <140969853+minispiki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectnova: add lolcrab at 0.4.1
Date: Tue, 27 Oct 2026 17:18:27 +0000
Message-ID: <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
In-Reply-To: <579720@nixpkgs.nixlore.dev>
References: <579720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579720/commits/f4ba6839455bae52fc8435e31faf2eb367d505d5
X-GitHub-Login: minispiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lolcrab/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/lo/lolcrab/package.nix

diff --git a/pkgs/by-name/lo/lolcrab/package.nix b/pkgs/by-name/lo/lolcrab/package.nix
new file mode 100644
index 000000000000..f793244543aa
--- /dev/null
+++ b/pkgs/by-name/lo/lolcrab/package.nix
@@ -0,0 +1,27 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lolcrab";
+  version = "0.4.1";
+  cargoHash = "sha256-xuHTh3Fo/6gNGrcPz7WArJ1nXQvWuHAopYBmVyCXUCU=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Like lolcat but with noise and more colorful. This is a fork of lcat.";
+    homepage = "https://github.com/mazznoer/lolcrab";
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+
+  src = fetchFromGitHub {
+    owner = "mazznoer";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-AfdCK8Xi523o45Ft9aLZPt4dZDdNLsn04QFCUVdgS5A=";
+  };
+})
