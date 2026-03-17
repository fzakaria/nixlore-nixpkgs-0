From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubihsm-shell: fix checkPhase race condition
Date: Tue, 17 Mar 2026 01:35:34 +0000
Message-ID: <500584.patch.1362be99eab3@nixpkgs.nixlore.dev>
In-Reply-To: <500584@nixpkgs.nixlore.dev>
References: <500584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500584/commits/1362be99eab3c86b36e4d2e1efe6fd5d8d436890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This passed locally but failed on hydra, guess my machine was too fast.

(cherry picked from commit 4182634002188c3c35aa2da2ab1102445010c030)
---
 pkgs/by-name/yu/yubihsm-shell/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
index 3cec92b5d7b7..f9214e5c4231 100644
--- a/pkgs/by-name/yu/yubihsm-shell/package.nix
+++ b/pkgs/by-name/yu/yubihsm-shell/package.nix
@@ -94,6 +94,12 @@ stdenv.mkDerivation (finalAttrs: {
     # so we expect a failure here, but it should at least try to connect
     yubihsm-connector -d </dev/null 1>&2 2>connector.log &
     yubihsm_pid=$!
+    idx=0
+    while ! grep takeoff connector.log >/dev/null && [ $idx -lt 10 ]; do
+      idx=$((idx+1))
+      echo "Waiting for yubihsm-connector startup (try: $idx)" >&2
+      sleep 1
+    done
     $out/bin/yubihsm-shell -Pv1 </dev/null || true
     kill -INT "$yubihsm_pid" && { wait "$yubihsm_pid" || true; }
     cat connector.log >&2
