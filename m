From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: use isolated /dev/shm for frame buffers
Date: Fri, 21 Aug 2026 18:20:28 +0000
Message-ID: <555151.patch.403a0526e139@nixpkgs.nixlore.dev>
In-Reply-To: <555151@nixpkgs.nixlore.dev>
References: <555151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555151/commits/403a0526e1396425a1b7d4d0753767c6737cfffa
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate will create shared memory buffers in /dev/shm and if it finds
them already existing, it will reuse the buffers already there. It doing
so can result in pretty hard to investigate issues if those buffers are
not appropriate.

This is not a problem for the official container-based workflow where
each new container startup will create a fresh `/dev/shm`.

ref: https://github.com/blakeblackshear/frigate/discussions/24048#discussioncomment-18109028
---
 nixos/modules/services/video/frigate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5ecb88bfb8a2..387dc965cbee 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -787,6 +787,7 @@ in
 
         # Caches
         PrivateTmp = true;
+        TemporaryFileSystem = "/dev/shm:mode=1777,nosuid,nodev";
         CacheDirectory = [
           "frigate"
           # https://github.com/blakeblackshear/frigate/discussions/18129
