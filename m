From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: fix imjournal invalidation reopen busy-loop
Date: Tue, 18 Aug 2026 10:17:39 +0000
Message-ID: <553864.patch.001d1e136596@nixpkgs.nixlore.dev>
In-Reply-To: <553864@nixpkgs.nixlore.dev>
References: <553864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553864/commits/001d1e136596718faad3567c115b6625492e64c0
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 696144047676..728a7619e15e 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -80,6 +80,16 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/rsyslog/rsyslog/commit/f7f774228273730ba1075f4cd457ae78303a8f08.patch";
       hash = "sha256-ww8Ade2eKrQygJduLMPFjxd/fmBnpQ4ePLEzHffPy90=";
     })
+
+    # Fix imjournal invalidation reopen busy-loop.
+    # Remove with rsyslog 8.2608.0 or newer.
+    # https://github.com/rsyslog/rsyslog/pull/7384
+    (fetchpatch {
+      name = "imjournal-invalidation-reopen-busy-loop.patch";
+      url = "https://github.com/rsyslog/rsyslog/commit/383f80f21f16c3c94e7d7a57b0a5af12cdac9d75.patch";
+      excludes = [ "ChangeLog" ];
+      hash = "sha256-RlhXoK+dAPBN2wu4V7GoFw/d+uWQzO7+nUkW5+z7QJY=";
+    })
   ];
 
   nativeBuildInputs = [
