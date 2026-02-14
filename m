From: "Stefan Nuernberger" <kabelfrickler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-tauri: fix hook for darwin builds
Date: Sat, 14 Feb 2026 12:09:57 +0000
Message-ID: <490369.patch.243e6f8f0692@nixpkgs.nixlore.dev>
In-Reply-To: <490369@nixpkgs.nixlore.dev>
References: <490369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490369/commits/243e6f8f0692c5545e5c488bac5845b5864fb677
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A handler with no commands will cause a syntax error.
A simple echo should be enough to fix it.

(cherry picked from commit ecd6799194da63fede1c849953b17666fa674abc)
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
