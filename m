From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.stable-baselines3: skip failing test on darwin
Date: Sat, 04 Jul 2026 23:56:05 +0000
Message-ID: <538536.patch.3b57fd6dd330@nixpkgs.nixlore.dev>
In-Reply-To: <538536@nixpkgs.nixlore.dev>
References: <538536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538536/commits/3b57fd6dd33007447ebaebb1375065cb255b50d0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stable-baselines3/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 7e7a1f927219..b75d6a126581 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -85,6 +85,10 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
     "test_report_figure_to_tensorboard"
     "test_unsupported_figure_format"
+
+    # Doesn't manage to find tqdm and rich from nativeCheckInputs
+    # ImportError: You must install tqdm and rich in order to use the progress bar callback
+    "test_callbacks"
   ];
 
   meta = {
