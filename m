From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] darcs: allow tls >= 2.2, http-client-tls >= 0.4
Date: Sun, 17 May 2026 14:03:00 +0000
Message-ID: <521260.patch.eaa79b902b16@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/eaa79b902b168a9b4c46b14de1615a2d3bbdb1ee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      |  3 +++
 .../haskell-modules/patches/darcs-tls-2.2.patch   | 15 +++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/darcs-tls-2.2.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9e8e57bcc791..0850a67902c6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2148,6 +2148,9 @@ with haskellLib;
       # fgl isn’t used; removing it avoids cross-compilation failures.
       # https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
       ./patches/darcs-remove-fgl-dependency.patch
+      # Allow tls >= 2.2, http-client-tls >= 0.4
+      # https://hub.darcs.net/darcs/darcs-screened/patch/523d0a3a5480024ea35fd5d17b35a05e9d3334a0
+      ./patches/darcs-tls-2.2.patch
     ])
   ];
 
diff --git a/pkgs/development/haskell-modules/patches/darcs-tls-2.2.patch b/pkgs/development/haskell-modules/patches/darcs-tls-2.2.patch
new file mode 100644
index 000000000000..c99286afa35a
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/darcs-tls-2.2.patch
@@ -0,0 +1,15 @@
+Based on https://hub.darcs.net/darcs/darcs-screened/patch/523d0a3a5480024ea35fd5d17b35a05e9d3334a0
+
+--- old/darcs.cabal	1970-01-01 01:00:01.000000000 +0100
++++ new/darcs.cabal	2026-08-13 14:18:55.376292224 +0200
+@@ -470,8 +470,8 @@
+       cpp-options:    -DHAVE_CRYPTON_CONNECTION
+       build-depends:  crypton-connection >= 0.4 && < 0.5,
+                       data-default      >= 0.7.1.3 && < 0.9,
+-                      http-client-tls   >= 0.3.5 && < 0.4,
+-                      tls               >= 2.0.6 && < 2.2
++                      http-client-tls   >= 0.3.5 && < 0.5,
++                      tls               >= 2.0.6 && < 2.5
+     else
+       -- cannot use crypton-connection >= 0.4, so
+       -- constraining indirect dependency to work around problems
