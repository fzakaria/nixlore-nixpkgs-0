From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/43] ceph: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:42 +0000
Message-ID: <481332.patch.cd8384670ef1@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/cd8384670ef153abaf469b1431c2ef67688b788a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
index 6e4713428d87..5afd24f0b573 100644
--- a/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
+++ b/pkgs/by-name/ce/ceph/old-python-packages/cryptography.nix
@@ -11,16 +11,13 @@
   rustc,
   setuptools-rust,
   openssl,
-  Security ? null,
   isPyPy,
   cffi,
   pkg-config,
   pytestCheckHook,
   pytest-subtests,
-  pythonOlder,
   pretend,
   libiconv,
-  libxcrypt,
   iso8601,
   py,
   pytz,
@@ -90,8 +87,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ libxcrypt ];
+  ];
 
   propagatedBuildInputs = lib.optionals (!isPyPy) [ cffi ];
 
