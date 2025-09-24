From: "Kamron Mirsamatov" <kronusk2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jprq: init at 2.4
Date: Wed, 24 Sep 2025 09:01:56 +0000
Message-ID: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
In-Reply-To: <445748@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748/commits/fdb3250080800972b609cd5a7e4689845b57350d
X-GitHub-Login: mmkamron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jprq/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/jp/jprq/package.nix

diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
new file mode 100644
index 000000000000..075a283e4873
--- /dev/null
+++ b/pkgs/by-name/jp/jprq/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "jprq";
+  version = "2.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "azimjohn";
+    repo = "jprq";
+    tag = version;
+    hash = "sha256-aOsknEmNXSOKwmCQtm5mibrw9VKpb7uOdOZsivYsz+g=";
+  };
+
+  vendorHash = "sha256-aK+7ca16jzvKEDEWjCiud52vHciy1ZUwlSxKjd6rc+U=";
+
+  subPackages = [
+    "cli"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/jprq
+  '';
+
+  meta = {
+    description = "Free and open tool for exposing local servers to public network";
+    homepage = "https://jprq.io";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mmkamron ];
+    mainProgram = "jprq";
+  };
+}
