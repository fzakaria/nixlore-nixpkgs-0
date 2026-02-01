From: "Stefan Nuernberger" <kabelfrickler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] cargo-tauri: fix hook for darwin builds
Date: Sun, 01 Feb 2026 07:40:40 +0000
Message-ID: <485860.patch.f1accbd0bc23@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/f1accbd0bc23898dfae15eb90f23e1734b8b514b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A handler with no commands will cause a syntax error.
A simple echo should be enough to fix it.
---
 pkgs/by-name/ca/cargo-tauri/hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
index 51606216cf89..d1f5c61d11df 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.sh
+++ b/pkgs/by-name/ca/cargo-tauri/hook.sh
@@ -93,6 +93,8 @@ tauriInstallHook() {
 }
 
 tauriFixupHook() {
+  echo "Executing tauriFixupHook"
+
   # NOTE: This runs as a preFixupPhase and does not replace the original hook.
   @fixupScript@
 }
