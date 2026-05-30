From: "voidhartt" <voidhartt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixpeek: init at 0.1.0
Date: Sat, 30 May 2026 09:05:34 +0000
Message-ID: <525885.patch.148970da4103@nixpkgs.nixlore.dev>
In-Reply-To: <525885@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885/commits/148970da4103b4ab5e9d9c7d16180757ebe7723a
X-GitHub-Login: voidhartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++++
 pkgs/by-name/ni/nixpeek/package.nix | 34 +++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixpeek/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e88cfa3c165..e589bbad0b6c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29199,6 +29199,12 @@
     githubId = 45292658;
     name = "Julius Schmitt";
   };
+  voidhartt = {
+    email = "voidhartt@gmail.com";
+    github = "voidhartt";
+    githubId = 235449536;
+    name = "voidhartt";
+  };
   voidnoi = {
     email = "voidnoi@proton.me";
     github = "VoidNoi";
diff --git a/pkgs/by-name/ni/nixpeek/package.nix b/pkgs/by-name/ni/nixpeek/package.nix
new file mode 100644
index 000000000000..ab16df90e3e5
--- /dev/null
+++ b/pkgs/by-name/ni/nixpeek/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "nixpeek";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "voidhartt";
+    repo = "NixPeek";
+    rev = "v0.1.0";
+    hash = "sha256-fNfxBlOtKj8mz0zR3h0dHZ0YQBq9czEjSk2Ge2j9zN8=";
+  };
+
+  vendorHash = "sha256-ecodI5ImNp1bkpNcUDKnKK/uUzJwOQ+u2lTz6eq7kM4=";
+
+  subPackages = [ "cmd/nixpeek" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Terminal UI for searching Nix packages with attrPath-first workflow";
+    homepage = "https://github.com/voidhartt/NixPeek";
+    license = lib.licenses.mit;
+    mainProgram = "nixpeek";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ voidhartt ];
+  };
+}
