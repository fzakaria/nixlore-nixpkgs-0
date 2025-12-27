From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/vm: fix race between qemu & virtiofsd
Date: Sat, 27 Dec 2025 21:40:28 +0000
Message-ID: <474637.patch.00c3b838fb3e@nixpkgs.nixlore.dev>
In-Reply-To: <474637@nixpkgs.nixlore.dev>
References: <474637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474637/commits/00c3b838fb3ed4e82ed70c65f5f86459567fabf8
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 55647b404ea8..c4ddc1f91ee5 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -296,6 +296,11 @@ rec {
       # Since we are running in a sandbox already, the difference between seccomp and none is minimal
       ${pkgs.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-store.sock --sandbox none --seccomp none --shared-dir "${storeDir}" &
       ${pkgs.virtiofsd}/bin/virtiofsd --xattr --socket-path virtio-xchg.sock --sandbox none --seccomp none --shared-dir xchg &
+
+      # Wait until virtiofsd has created these sockets to avoid race condition.
+      until [[ -e virtio-store.sock ]]; do sleep 1; done
+      until [[ -e virtio-xchg.sock ]]; do sleep 1; done
+
       ${qemuCommand}
       EOF
 
