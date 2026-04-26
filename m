From: "Bohan Zhang" <32930283+AngelPone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-hello: fix build
Date: Sun, 26 Apr 2026 12:10:24 +0000
Message-ID: <513685.patch.c8134c551844@nixpkgs.nixlore.dev>
In-Reply-To: <513685@nixpkgs.nixlore.dev>
References: <513685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513685/commits/c8134c551844e348f9613181a20d6e13887414a4
X-GitHub-Login: AngelPone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-hello/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
index 1efe5ebc1d24..ee888b81930c 100644
--- a/pkgs/by-name/nw/nwg-hello/package.nix
+++ b/pkgs/by-name/nw/nwg-hello/package.nix
@@ -47,6 +47,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "/usr/share/xsessions" "/run/current-system/sw/share/xsessions" \
       --replace-fail "/usr/share/wayland-sessions" "/run/current-system/sw/share/wayland-sessions"
 
+    substituteInPlace nwg-hello-default.css \
+      --replace-fail "/usr/share/nwg-hello/nwg.jpg" "$out/share/nwg-hello/nwg.jpg"
+
     substituteInPlace nwg_hello/ui.py --replace-fail '/usr/share/nwg-hello' "$out/share/nwg-hello"
   '';
 
