From: "Jakob Lechner" <mail@jalr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: fix `sh` not found in subscribe command
Date: Wed, 06 May 2026 14:01:42 +0000
Message-ID: <517319.patch.60bf958aea5c@nixpkgs.nixlore.dev>
In-Reply-To: <517319@nixpkgs.nixlore.dev>
References: <517319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517319/commits/60bf958aea5cabc75c310fbf4dbf4cb986f8c0ba
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntfy's CLI supports running a command for every incoming message via:

    ntfy subscribe TOPIC COMMAND

See: https://docs.ntfy.sh/subscribe/cli/#run-command-for-every-message

The upstream source hardcodes `sh` as the script launcher in
`cmd/subscribe_unix.go` and `cmd/subscribe_darwin.go`:

```go
scriptLauncher = []string{"sh", "-c"}
```

On NixOS, `sh` is not available in $PATH, causing command execution
to fail with:

    Command failed: exec: "sh": executable file not found in $PATH

Replace the hardcoded `sh` with nixpkgs' runtimeShell, which resolves
to the system's configured shell (typically bash).
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 6f90ad89499c..cb0a87b9a74e 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -8,6 +8,7 @@
   mkdocs,
   python3,
   python3Packages,
+  runtimeShell,
 }:
 
 buildGoModule (
@@ -71,6 +72,12 @@ buildGoModule (
 
     postPatch = ''
       sed -i 's# /bin/echo# echo#' Makefile
+      substituteInPlace \
+          cmd/subscribe_unix.go \
+          cmd/subscribe_darwin.go \
+        --replace \
+          'scriptLauncher = []string{"sh", "-c"}' \
+          'scriptLauncher = []string{"${runtimeShell}", "-c"}'
     '';
 
     preBuild = ''
