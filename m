From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bamtools: fix build against jsoncpp 1.9.7
Date: Tue, 12 May 2026 13:00:34 +0000
Message-ID: <519413.patch.55aebd2d1159@nixpkgs.nixlore.dev>
In-Reply-To: <519413@nixpkgs.nixlore.dev>
References: <519413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519413/commits/55aebd2d1159af51e935206faf661ac6f9281f5d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bamtools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/bamtools/package.nix b/pkgs/by-name/ba/bamtools/package.nix
index 97b25bff2ab6..fbbcbfc3719a 100644
--- a/pkgs/by-name/ba/bamtools/package.nix
+++ b/pkgs/by-name/ba/bamtools/package.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3kIa407YgBpulh2koQQFK/RLmGEZvEvTnZyWKm+pngg=";
   };
 
+  # jsoncpp 1.9.7 only exports its std::string_view overloads, which require C++17 callers.
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail "CXX_STANDARD 11" "CXX_STANDARD 17"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
