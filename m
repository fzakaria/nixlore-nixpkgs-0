From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/podman: fix sleep binary path in quadlet test
Date: Sat, 23 Aug 2025 22:14:34 +0000
Message-ID: <436299.patch.804e7d469eae@nixpkgs.nixlore.dev>
In-Reply-To: <436299@nixpkgs.nixlore.dev>
References: <436299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436299/commits/804e7d469eae94f9205df383374e9673c4d45718
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 164f769b1fb0..a7b36336d19a 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -7,7 +7,7 @@ import ../make-test-python.nix (
 
       [Container]
       Image=localhost/scratchimg:latest
-      Exec=bash -c 'trap exit SIGTERM SIGINT; while true; do sleep 1; done'
+      Exec=bash -c 'trap exit SIGTERM SIGINT; while true; do /bin/sleep 1; done'
       ContainerName=quadlet
       Volume=/nix/store:/nix/store
       Volume=/run/current-system/sw/bin:/bin
