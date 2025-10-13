From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgit: init at 1.1.0
Date: Mon, 13 Oct 2025 05:39:51 +0000
Message-ID: <451566.patch.d443501cb0c5@nixpkgs.nixlore.dev>
In-Reply-To: <451566@nixpkgs.nixlore.dev>
References: <451566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451566/commits/d443501cb0c57c5604aef8c0bfb39c91ebadb440
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgit/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgit/package.nix

diff --git a/pkgs/by-name/pg/pgit/package.nix b/pkgs/by-name/pg/pgit/package.nix
new file mode 100644
index 000000000000..e464b2e6a53d
--- /dev/null
+++ b/pkgs/by-name/pg/pgit/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  runCommand,
+  git, # for passthru tests
+  pgit, # for passthru tests
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pgit";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "picosh";
+    repo = "pgit";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-81ZiaY973+mGnYbDX+6fhe9NTYjQhWsvdpW0v42pasw=";
+  };
+
+  vendorHash = "sha256-in8GVcOlGsvmcbegJmYwvE0AVJhVJ83x1v3ymV0uTpg=";
+
+  passthru.tests.smoke =
+    runCommand "pgit-smoke-test"
+      {
+        buildInputs = [ git ];
+      }
+      ''
+        ${lib.getExe git} init -b smoke
+        ${lib.getExe git} config --local user.name "Nick Spackages"
+        ${lib.getExe git} config --local user.email "nixbld@localhost"
+        echo "Read me please" > README
+        ${lib.getExe git} add README
+        ${lib.getExe git} commit -m "First commit"
+        ${lib.getExe pgit} -desc "The description" -revs smoke -repo . -out ./public
+        grep "The description" ./public/index.html
+        grep "First commit" ./public/logs/smoke/index.html
+        grep "Read me please" ./public/tree/smoke/item/README.html
+        touch $out
+      '';
+
+  meta = with lib; {
+    description = "static site generator for git";
+    homepage = "https://pgit.pico.sh/";
+    license = licenses.mit;
+    mainProgram = "pgit";
+    maintainers = with maintainers; [ jaculabilis ];
+  };
+})
