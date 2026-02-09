From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/51] sycl-info: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:56 +0000
Message-ID: <488870.patch.48441991ffe3@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/48441991ffe3cd7da002a26e9705fced6505b760
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sycl-info/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sycl-info/package.nix b/pkgs/by-name/sy/sycl-info/package.nix
index 676cbb2bee94..97e45b3e8696 100644
--- a/pkgs/by-name/sy/sycl-info/package.nix
+++ b/pkgs/by-name/sy/sycl-info/package.nix
@@ -50,7 +50,11 @@ stdenv.mkDerivation {
   ];
 
   # Required for ronn to compile the manpage.
-  RUBYOPT = "-KU -E utf-8:utf-8";
+  env.RUBYOPT = toString [
+    "-KU"
+    "-E"
+    "utf-8:utf-8"
+  ];
 
   meta = {
     homepage = "https://github.com/codeplaysoftware/sycl-info";
