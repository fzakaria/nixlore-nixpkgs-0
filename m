From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fw-ectool: fix build
Date: Wed, 08 Oct 2025 08:20:36 +0000
Message-ID: <449815.patch.2e6e865e3634@nixpkgs.nixlore.dev>
In-Reply-To: <449815@nixpkgs.nixlore.dev>
References: <449815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449815/commits/2e6e865e3634185e5bba3eea4fefe11aae3d1756
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fw-ectool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fw/fw-ectool/package.nix b/pkgs/by-name/fw/fw-ectool/package.nix
index fd5bc5e87814..973dd3de25ed 100644
--- a/pkgs/by-name/fw/fw-ectool/package.nix
+++ b/pkgs/by-name/fw/fw-ectool/package.nix
@@ -36,6 +36,10 @@ stdenv.mkDerivation {
     libftdi1
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm555 src/ectool "$out/bin/ectool"
