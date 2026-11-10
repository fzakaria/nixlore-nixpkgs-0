From: "Thieu Phu" <cps@Phus-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] voiceio: add pygobject3 to the package python deps
Date: Tue, 10 Nov 2026 11:48:55 +0000
Message-ID: <586055.patch.78884b05c9b3@nixpkgs.nixlore.dev>
In-Reply-To: <586055@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055/commits/78884b05c9b3365c7b1f4c5b573d0a5bee6b2180
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index 1af9eeba2cae..90f03223f232 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -31,9 +31,14 @@ let
     pynput
     pystray
     pillow
+    # PyGObject for the IBus engine / AppIndicator tray subprocesses. Upstream
+    # treats it as a distro package (not pip-installable in a venv), hence the
+    # separate `systemPython` env; in nixpkgs it is a normal python package, so
+    # the package interpreter can satisfy the gi probes too.
+    pygobject3
   ];
 
-  systemPython = python3.withPackages (ps: runtimeDeps ++ [ ps.pygobject3 ]);
+  systemPython = python3.withPackages (ps: runtimeDeps);
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "voiceio";
