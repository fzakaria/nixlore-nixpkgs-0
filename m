From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-generate-html: init at 0.5.3
Date: Sat, 11 Apr 2026 20:52:46 +0000
Message-ID: <509082.patch.ebb38447aaeb@nixpkgs.nixlore.dev>
In-Reply-To: <509082@nixpkgs.nixlore.dev>
References: <509082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509082/commits/ebb38447aaebddd355d5340b542afa05f3eb94fd
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openapi-generate-html/package.nix      | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi-generate-html/package.nix

diff --git a/pkgs/by-name/op/openapi-generate-html/package.nix b/pkgs/by-name/op/openapi-generate-html/package.nix
new file mode 100644
index 000000000000..10ec46d42b0e
--- /dev/null
+++ b/pkgs/by-name/op/openapi-generate-html/package.nix
@@ -0,0 +1,19 @@
+{ buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "openapi-generate-html";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "qazsato";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-+RmwoRhvfkaj/d3EwID7E6noVV+M3h6pe7IEVYyuUwk=";
+  };
+
+  dontNpmBuild = true;
+
+  npmDepsHash = "sha256-7yYM43fAR2HLACOQNw7N/t8Lk+17qNfeDKzfb1wx/0U=";
+
+  __structuredAttrs = true;
+}
