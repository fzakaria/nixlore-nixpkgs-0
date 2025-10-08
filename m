From: "Anatolii Smolianinov" <zarkonesmall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: add cmake4 build support
Date: Wed, 08 Oct 2025 09:20:17 +0000
Message-ID: <449834.patch.dfce1bbe5559@nixpkgs.nixlore.dev>
In-Reply-To: <449834@nixpkgs.nixlore.dev>
References: <449834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449834/commits/dfce1bbe55591359d015620227439db5fe4b7279
X-GitHub-Login: zarkone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index e2719e11d978..068045540b59 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-bbjV3+41cxAlKCEd1/nvnZ19GhctWOr5Lu4X+Vg3EAk=";
   };
 
+  # TODO: drop -DCMAKE_POLICY_VERSION_MINIMUM once maim adds CMake 4 support
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
   nativeBuildInputs = [
     cmake
     pkg-config
