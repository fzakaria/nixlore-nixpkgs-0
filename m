From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipv8-rust-tunnels: enable pyo3 abi3 forward compat for python 3.14
Date: Mon, 11 May 2026 07:54:01 +0000
Message-ID: <518963.patch.6674230b249a@nixpkgs.nixlore.dev>
In-Reply-To: <518963@nixpkgs.nixlore.dev>
References: <518963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518963/commits/6674230b249ae8ab0cb25ff3d8b42eca72c3feb3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipv8-rust-tunnels/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
index 2f75cad47f18..355b777eb5f7 100644
--- a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
+++ b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
@@ -21,6 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-axWG5cJtNaoZl7cG+Zyo1k+eA8pXHDWFgHqpTmQNHlo=";
   };
 
+  # pyo3 0.23 has no python 3.14 support yet.
+  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;
+
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
