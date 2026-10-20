From: "Tyler Pittman" <tyler.ray.pittman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia: split patchelf invocations
Date: Tue, 20 Oct 2026 13:24:16 +0000
Message-ID: <576397.patch.70ec0449ae1b@nixpkgs.nixlore.dev>
In-Reply-To: <576397@nixpkgs.nixlore.dev>
References: <576397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576397/commits/70ec0449ae1b034051030931d0163a4790738266
X-GitHub-Login: TPi-Home
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index cf0a4fefd399..65daf1afebb4 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -200,8 +200,10 @@ installPhase() {
                 install -Dm755 $i $bin/bin/$i
                 # unmodified binary backup for mounting in containers
                 install -Dm755 $i $bin/origBin/$i
-                patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-                    --set-rpath $out/lib:$libPath $bin/bin/$i
+                # Two separate patchelf invocations to workaround
+                # https://github.com/NixOS/nixpkgs/issues/576412
+                patchelf --set-rpath "$out/lib:$libPath" "$bin/bin/$i"
+                patchelf --interpreter "$(cat "$NIX_CC/nix-support/dynamic-linker")" "$bin/bin/$i"
             fi
         done
         substituteInPlace nvidia-bug-report.sh \
