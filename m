From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system-tarball: ignore physical input hardlinks
Date: Mon, 19 Oct 2026 03:34:19 +0000
Message-ID: <575832.patch.1bc3e6e6dcd3@nixpkgs.nixlore.dev>
In-Reply-To: <575832@nixpkgs.nixlore.dev>
References: <575832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575832/commits/1bc3e6e6dcd33b326308ee85008a38a1fe29ba99
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dereference hardlinks while archiving so store optimization does not change tar metadata. Symbolic links remain symbolic links.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 nixos/lib/make-system-tarball.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
index ea24dcf9842d..b76a38bb8c9b 100644
--- a/nixos/lib/make-system-tarball.sh
+++ b/nixos/lib/make-system-tarball.sh
@@ -41,7 +41,8 @@ mkdir -p $out/tarball
 
 rm env-vars
 
-time tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c * $extraArgs | $compressCommand > $out/tarball/$fileName.tar${extension}
+# Store optimization can change hardlink topology without changing input NARs.
+time tar --hard-dereference --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c * $extraArgs | $compressCommand > $out/tarball/$fileName.tar${extension}
 
 mkdir -p $out/nix-support
 echo $system > $out/nix-support/system
