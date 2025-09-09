From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: allow setuptools_rust 1.12
Date: Tue, 09 Sep 2025 16:58:36 +0000
Message-ID: <441513.patch.23f1db638cdd@nixpkgs.nixlore.dev>
In-Reply-To: <441513@nixpkgs.nixlore.dev>
References: <441513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441513/commits/23f1db638cdd96f479516cfe7aea6eba461d6f8d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matrix has a strict upper bound as a precaution to avoid spurious build
and runtime issues, but the diff[1] looks safe enough for an upgrade.

[1] https://github.com/PyO3/setuptools-rust/compare/v1.11.1...v1.12.0
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index a0791b5ac5f5..435ef1c25ffb 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -29,6 +29,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-qpgDErV1VVzaUHHQX4ReXCPihdrSKI/4HtbDeQIblR8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_rust>=1.3,<=1.11.1" "setuptools_rust<=1.12,>=1.3"
+  '';
+
   build-system = with python3Packages; [
     poetry-core
     setuptools-rust
