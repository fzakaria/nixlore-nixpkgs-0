From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/56] fluxer-server: make update.py respect --stdout
Date: Wed, 14 Oct 2026 17:11:06 +0000
Message-ID: <574069.patch.5eb5365a5281@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/5eb5365a5281811385efa7445523889aaf48839b
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-server/update.py | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxer-server/update.py b/pkgs/by-name/fl/fluxer-server/update.py
index e6db4d9792c5..da754c3beb19 100755
--- a/pkgs/by-name/fl/fluxer-server/update.py
+++ b/pkgs/by-name/fl/fluxer-server/update.py
@@ -56,6 +56,13 @@ class Pin:
             json.dump(pin, fd, indent=2)
             fd.write("\n")
 
+    def print(self):
+        pin = dataclasses.asdict(self)
+        del pin["filename"]
+        del pin["owner"]
+        del pin["repo"]
+        json.dump(pin, sys.stdout, indent=2)
+
     def get_fod_hash_from_expr(self, expr):
         """
         Builds `expr` and scans the output for the fod hash mismatch,
@@ -232,4 +239,7 @@ if __name__ == "__main__":
 
     pin.rebar = pin.get_fod_hash_rebar("fluxer_gateway")
 
-    pin.write()
+    if results.stdout:
+        pin.print()
+    else:
+        pin.write()
