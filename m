From: "fjij" <30779570+fjij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stackblaster: init
Date: Sat, 15 Aug 2026 02:39:15 +0000
Message-ID: <552853.patch.ddad36623f7e@nixpkgs.nixlore.dev>
In-Reply-To: <552853@nixpkgs.nixlore.dev>
References: <552853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552853/commits/ddad36623f7e2050b3df7ebd1b137ab37a9cbeb1
X-GitHub-Login: fjij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackblaster/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/st/stackblaster/package.nix

diff --git a/pkgs/by-name/st/stackblaster/package.nix b/pkgs/by-name/st/stackblaster/package.nix
new file mode 100644
index 000000000000..abbe00d0c7c0
--- /dev/null
+++ b/pkgs/by-name/st/stackblaster/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+}:
+
+buildGoModule {
+  pname = "stackblaster";
+  version = "unstable-2026-08-14";
+
+  src = fetchFromGitHub {
+    owner = "fjij";
+    repo = "stackblaster";
+    rev = "b7df4fcbf703f1ee469b82dd049a934680c6c685";
+    hash = "sha256-9GEFqhvPlDmpfWIS6TzvxUlp1+Za32Dr6kIAJj98J7Q=";
+  };
+
+  vendorHash = "sha256-+m/P4ISOp+l/CDSW8yLbebSeedlSG7uDb4ngYSkApzA=";
+
+  subPackages = [ "cmd/sb" ];
+
+  nativeCheckInputs = [ git ];
+
+  meta = with lib; {
+    description = "TODO";
+    homepage = "https://github.com/fjij/stackblaster";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "stackblaster";
+  };
+}
