From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stytra: fix build with pkg-resources-backport
Date: Fri, 30 Oct 2026 06:07:24 +0000
Message-ID: <580813.patch.ae79700240d0@nixpkgs.nixlore.dev>
In-Reply-To: <580813@nixpkgs.nixlore.dev>
References: <580813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580813/commits/ae79700240d06ce604618e2dcf2f1d8528f8da31
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package failed to build due to:

```
stytra/gui/buttons.py:4: in <module>
    import pkg_resources
E   ModuleNotFoundError: No module named 'pkg_resources'
```

Root cause is related to `setuptools` removing `pkg_resources` module
as part of `v82.0.0` release [1]. This was eventually updated in
`nixpkgs` as part of #521373 on 2026/05/29. Build failure of this
package on unstable begin on 2026/07/09 (roughly aligning with usual
staging cycle).

Simply add standalone redistribution of pkg_resources to fix build

[1] https://github.com/pypa/setuptools/commit/8ba2f3829a8aae66165d9745bf838982dafb3f96
---
 pkgs/development/python-modules/stytra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/stytra/default.nix b/pkgs/development/python-modules/stytra/default.nix
index 19a53fbfcbb7..a8ef5b5e8004 100644
--- a/pkgs/development/python-modules/stytra/default.nix
+++ b/pkgs/development/python-modules/stytra/default.nix
@@ -18,6 +18,7 @@
   opencv4,
   pandas,
   pims,
+  pkg-resources-backport,
   pyqt5,
   pyqtgraph,
   pyserial,
@@ -71,6 +72,7 @@ buildPythonPackage rec {
     imageio-ffmpeg
     arrayqueues
     av
+    pkg-resources-backport
   ];
 
   nativeCheckInputs = [
