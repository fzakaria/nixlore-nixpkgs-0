From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh_10_2: drop
Date: Tue, 28 Oct 2025 07:39:14 +0000
Message-ID: <456392.patch.6301423f62cb@nixpkgs.nixlore.dev>
In-Reply-To: <456392@nixpkgs.nixlore.dev>
References: <456392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456392/commits/6301423f62cb173aa3528289488aaa7b0018b62b
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main openssh package has already been updated in [1].

[1] https://github.com/NixOS/nixpkgs/pull/450658

This reverts commit 249e1f973023eb9deb6e0be00e09ad74301d22c7.
---
 pkgs/tools/networking/openssh/default.nix | 25 -----------------------
 pkgs/top-level/all-packages.nix           |  4 ----
 2 files changed, 29 deletions(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 9d7bf1ebb135..6e95321b3de1 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -37,31 +37,6 @@ in
     };
   };
 
-  openssh_10_2 = common rec {
-    pname = "openssh";
-    version = "10.2p1";
-
-    src = fetchurl {
-      url = urlFor version;
-      hash = "sha256-zMQsBBmTeVkmP6Hb0W2vwYxWuYTANWLSk3zlamD3mLI=";
-    };
-
-    extraPatches = [
-      # Use ssh-keysign from PATH
-      # ssh-keysign is used for host-based authentication, and is designed to be used
-      # as SUID-root program. OpenSSH defaults to referencing it from libexec, which
-      # cannot be made SUID in Nix.
-      ./ssh-keysign-8.5.patch
-    ];
-    extraMeta = {
-      maintainers = with lib.maintainers; [
-        philiptaron
-        numinit
-      ];
-      teams = [ lib.teams.helsinki-systems ];
-    };
-  };
-
   openssh_hpn = common rec {
     pname = "openssh-with-hpn";
     version = "10.2p1";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28850c752201..944b0550d62a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3629,10 +3629,6 @@ with pkgs;
     etcDir = "/etc/ssh";
   };
 
-  openssh_10_2 = opensshPackages.openssh_10_2.override {
-    etcDir = "/etc/ssh";
-  };
-
   opensshTest = openssh.tests.openssh;
 
   opensshWithKerberos = openssh.override {
