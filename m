From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/62] nixos-install: add --store-path
Date: Fri, 30 Jan 2026 10:46:34 +0000
Message-ID: <485288.patch.5c2ff9d7d156@nixpkgs.nixlore.dev>
In-Reply-To: <485288@nixpkgs.nixlore.dev>
References: <485288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485288/commits/5c2ff9d7d156e79c78d9d63daa8479a4607a1b67
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as yet another alias for `--system/--closure`, but it's at least
consistent with the recently added `--store-path` flag in
`nixos-rebuild` (#482430)
---
 pkgs/by-name/ni/nixos-install/nixos-install.8  | 4 ++--
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.8 b/pkgs/by-name/ni/nixos-install/nixos-install.8
index 2e7edd8d641e..5b4f8c936720 100644
--- a/pkgs/by-name/ni/nixos-install/nixos-install.8
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.8
@@ -12,7 +12,7 @@
 .Op Fl -verbose | v
 .Op Fl I Ar path
 .Op Fl -root Ar root
-.Op Fl -system | -closure Ar path
+.Op Fl -system | -closure | -store-path Ar path
 .Op Fl -flake Ar flake-uri
 .Op Fl -file | f Ar path
 .Op Fl -attr | A Ar attrPath
@@ -94,7 +94,7 @@ Defaults to
 .Ar root
 as the root of the NixOS installation.
 .
-.It Fl -system Ar path , Fl -closure Ar path
+.It Fl -system Ar path , Fl -closure Ar path , Fl -store-path Ar path
 If one of those options is provided,
 .Nm
 will install the specified closure rather than attempt to build one from
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 2a592223a921..fe3a8bf26d45 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -36,7 +36,7 @@ while [ "$#" -gt 0 ]; do
         --root)
             mountPoint="$1"; shift 1
             ;;
-        --system|--closure)
+        --system|--closure|--store-path)
             system="$1"; shift 1
             ;;
         --flake)
