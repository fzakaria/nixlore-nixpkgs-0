From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xray: 26.9.9 -> 26.10.31
Date: Wed, 21 Oct 2026 20:17:22 +0000
Message-ID: <576986.patch.44c80b5d2e48@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986/commits/44c80b5d2e483844709603bc95914488de540020
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray/package.nix            | 25 +++++++---
 pkgs/by-name/xr/xray/use-system-certs.patch | 54 +++++++++++++++++++++
 2 files changed, 71 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/xr/xray/use-system-certs.patch

diff --git a/pkgs/by-name/xr/xray/package.nix b/pkgs/by-name/xr/xray/package.nix
index f399f2f30caa..448d9bab2221 100644
--- a/pkgs/by-name/xr/xray/package.nix
+++ b/pkgs/by-name/xr/xray/package.nix
@@ -5,24 +5,33 @@
   buildGo127Module,
   makeWrapper,
   nix-update-script,
-  v2ray-rules-dat,
+  xray-rules-dat,
   assets ? [
-    v2ray-rules-dat
+    xray-rules-dat
   ],
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "xray";
-  version = "26.9.9";
+  version = "26.10.31";
 
   src = fetchFromGitHub {
     owner = "XTLS";
     repo = "Xray-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GqPEAgWM9Wx19uxMj0LGeOyHreLbU0IMSmalwLe/SIc=";
+    hash = "sha256-wTKW8XUP/HXWI7e4jbBw3aGSPpPX7KjkxFwLMb9vxSA=";
   };
 
-  vendorHash = "sha256-6Qa05hFdvfLlH8WQd426IU7MScmeevIgrgP5037pNek=";
+  vendorHash = "sha256-+beH/Cfu3YLo6CmP/vFo0ULQ89NzZ8MFPfTYs+V/Sow=";
+
+  patches = [
+    ./use-system-certs.patch
+  ];
+
+  postPatch = ''
+    sed -i '/golang\.org\/x\/crypto\/x509roots\/fallback/d' go.mod
+    sed -i '/golang\.org\/x\/crypto\/x509roots\/fallback/d' go.sum
+  '';
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -41,14 +50,14 @@ buildGo127Module (finalAttrs: {
   '';
 
   assetsDrv = symlinkJoin {
-    name = "v2ray-assets";
+    name = "xray-assets";
     paths = assets;
   };
 
   postFixup = ''
     wrapProgram $out/bin/xray \
-      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/v2ray \
-      --set-default XRAY_LOCATION_ASSET $assetsDrv/share/v2ray
+      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/xray \
+      --set-default XRAY_LOCATION_ASSET $assetsDrv/share/xray
   '';
 
   passthru = {
diff --git a/pkgs/by-name/xr/xray/use-system-certs.patch b/pkgs/by-name/xr/xray/use-system-certs.patch
new file mode 100644
index 000000000000..8fbb53fb75c8
--- /dev/null
+++ b/pkgs/by-name/xr/xray/use-system-certs.patch
@@ -0,0 +1,54 @@
+diff --git a/transport/internet/tls/config.go b/transport/internet/tls/config.go
+index 71bd6cec..e48eb4cd 100644
+--- a/transport/internet/tls/config.go
++++ b/transport/internet/tls/config.go
+@@ -19,7 +19,6 @@ import (
+ 	"github.com/xtls/xray-core/common/platform/filesystem"
+ 	"github.com/xtls/xray-core/common/protocol/tls/cert"
+ 	"github.com/xtls/xray-core/transport/internet"
+-	"golang.org/x/crypto/x509roots/fallback/bundle"
+ )
+ 
+ var globalSessionCache = tls.NewLRUClientSessionCache(128)
+@@ -580,38 +579,17 @@ func verifyChain(certs []*x509.Certificate, pinnedPeerCertSha256 [][]byte) (veri
+ 	return certNotFound, nil
+ }
+ 
+-var bundleCertPool = sync.OnceValue(func() *x509.CertPool {
+-	pool := x509.NewCertPool()
+-	for r := range bundle.Roots() {
+-		cert, err := x509.ParseCertificate(r.Certificate)
+-		if err != nil {
+-			continue
+-		}
+-		if r.Constraint != nil {
+-			pool.AddCertWithConstraint(cert, r.Constraint)
+-		} else {
+-			pool.AddCert(cert)
+-		}
+-	}
+-	return pool
+-})
+-
+ var systemCertPool = sync.OnceValue(func() *x509.CertPool {
+ 	pool, err := x509.SystemCertPool()
+ 	if err != nil {
+-		// use bundle cert pool as fallback
+-		pool = bundleCertPool()
++		panic("This panic is related to a specific nixpkgs patch. Please create an issue in the nixpkgs repository. Reference: https://github.com/NixOS/nixpkgs/pull/576986")
+ 	}
+ 	return pool
+ })
+ 
+ // pool should not be modified directly, use CertPool.Clone() if needed.
+-func loadCA(useSystem bool) *x509.CertPool {
++func loadCA(_ bool) *x509.CertPool {
+ 	var pool *x509.CertPool
+-	if useSystem {
+-		pool = systemCertPool()
+-	} else {
+-		pool = bundleCertPool()
+-	}
++	pool = systemCertPool()
+ 	return pool
+ }
