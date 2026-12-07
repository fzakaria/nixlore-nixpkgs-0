From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.coffea: skip failing test (after vector bump to 1.9.1)
Date: Mon, 07 Dec 2026 23:42:38 +0000
Message-ID: <599007.patch.47db758f2eb9@nixpkgs.nixlore.dev>
In-Reply-To: <599007@nixpkgs.nixlore.dev>
References: <599007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599007/commits/47db758f2eb9e32d560953d686cf1342bdfd7a42
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coffea/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index a5b30bd312fa..b7fabb29bc96 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -106,6 +106,10 @@ buildPythonPackage (finalAttrs: {
     # https://github.com/scikit-hep/coffea/issues/1246
     "test_packed_selection_cutflow_dak" # cutflow.npz
     "test_packed_selection_nminusone_dak" # nminusone.npz
+
+    # vector>=1.9.1 no longer "overtouches" phi columns (scikit-hep/vector#773),
+    # but the expected column list still includes Electron_phi and Muon_phi
+    "test_tracing_nanoevents"
   ];
 
   __darwinAllowLocalNetworking = true;
