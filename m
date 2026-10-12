From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chatgpt: recheck cache identity after lock conversions
Date: Mon, 12 Oct 2026 23:45:41 +0000
Message-ID: <573417.patch.87307ba875bd@nixpkgs.nixlore.dev>
In-Reply-To: <573417@nixpkgs.nixlore.dev>
References: <573417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573417/commits/87307ba875bd24d285f1b99aacf8ccfcfe16b1cd
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/launcher.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
index bea896e50329..042425b7929b 100644
--- a/pkgs/by-name/ch/chatgpt/launcher.nix
+++ b/pkgs/by-name/ch/chatgpt/launcher.nix
@@ -58,6 +58,11 @@ writeShellApplication {
         echo "ChatGPT bundled-plugin cache needs repair but is in use; close the running app and retry." >&2
         exit 1
       fi
+      # flock conversion can release the old lock; tmpfiles may replace the tree.
+      [[ "$resourcesPath" -ef "/proc/self/fd/$resourcesLockFd" ]] || {
+        echo "ChatGPT bundled-plugin cache changed during locking; retry launch." >&2
+        exit 1
+      }
       rm -f "$resourcesPath/.complete"
       ln -sfn -t "$resourcesPath" \
         "$CHATGPT_RESOURCES_SOURCE"/{codex,codex-code-mode-host,cua_node,native,rg,tectonic}
@@ -77,6 +82,10 @@ writeShellApplication {
       sync --file-system "$resourcesPath"
       # The launched app retains a shared lock so tmpfiles skips its resources.
       flock --shared "$resourcesLockFd"
+      [[ "$resourcesPath" -ef "/proc/self/fd/$resourcesLockFd" ]] || {
+        echo "ChatGPT bundled-plugin cache changed during locking; retry launch." >&2
+        exit 1
+      }
     fi
     exec {initLockFd}>&-
 
