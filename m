From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] golazo: Disable update flag for package
Date: Wed, 04 Nov 2026 01:09:47 +0000
Message-ID: <582941.patch.0c5c6a6affab@nixpkgs.nixlore.dev>
In-Reply-To: <582941@nixpkgs.nixlore.dev>
References: <582941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582941/commits/0c5c6a6affabd281714d5889c7299498d61f8abd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream program has an imperative self-update feature. However, it
does not work with the software when packaged through nix.

(cherry picked from commit 60c95a7837735237c8e75bad615ffecf2718ba61)
---
 .../go/golazo/0001-disable-update-flag.patch    | 17 +++++++++++++++++
 pkgs/by-name/go/golazo/package.nix              |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/go/golazo/0001-disable-update-flag.patch

diff --git a/pkgs/by-name/go/golazo/0001-disable-update-flag.patch b/pkgs/by-name/go/golazo/0001-disable-update-flag.patch
new file mode 100644
index 000000000000..fa6d14a418bd
--- /dev/null
+++ b/pkgs/by-name/go/golazo/0001-disable-update-flag.patch
@@ -0,0 +1,17 @@
+diff --git i/cmd/root.go w/cmd/root.go
+index 7b42feb..c5d01f7 100644
+--- i/cmd/root.go
++++ w/cmd/root.go
+@@ -124,10 +124,10 @@ func decideUpdate(current, latest string, fetchErr error) (proceed bool, message
+ 		return false, "Running a dev build; skipping update."
+ 	}
+ 	if fetchErr != nil || latest == "" {
+-		return true, ""
++		return false, "The update flag is unsupported for the nixpkgs package."
+ 	}
+ 	if version.IsOlder(current, latest) {
+-		return true, ""
++		return false, "The update flag is unsupported for the nixpkgs package."
+ 	}
+ 	return false, fmt.Sprintf("Already on the latest version (%s).", current)
+ }
diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index 074318f75e58..1b40825170ad 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-M2gfqU5rOfuiVSZnH/Dr8OVmDhyU2jYkgW7RuIUTd+E=";
 
+  patches = [ ./0001-disable-update-flag.patch ];
+
   subPackages = [ "." ];
 
   ldflags = [
