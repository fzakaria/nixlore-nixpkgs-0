From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svxlink: fix build against jsoncpp
Date: Thu, 07 May 2026 16:19:49 +0000
Message-ID: <517747.patch.0994edf68cea@nixpkgs.nixlore.dev>
In-Reply-To: <517747@nixpkgs.nixlore.dev>
References: <517747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517747/commits/0994edf68cea8ed5a652083fc84c40d968dbcaec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svxlink/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
index 1b7a3bb3fd66..a19e96491929 100644
--- a/pkgs/by-name/sv/svxlink/package.nix
+++ b/pkgs/by-name/sv/svxlink/package.nix
@@ -40,6 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "RTLSDR_INCLUDE_DIRS" "${lib.getInclude rtl-sdr}/include")
   ];
 
+  postPatch = ''
+    # match jsoncpp's c++17 ABI (string_view overloads); upstream pins c++11
+    substituteInPlace cmake/Modules/FindSIGC2.cmake \
+      --replace-fail '"--std=c++11"' '"--std=c++17"'
+  '';
+
   dontWrapQtApps = true;
 
   nativeBuildInputs = [
