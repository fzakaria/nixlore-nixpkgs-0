From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] fix: volumes from flag
Date: Mon, 08 Sep 2025 09:47:12 +0000
Message-ID: <441161.patch.8e0917aba5dc@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/8e0917aba5dcc2b35cc2feee914ea3da3a1ba96e
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner/podman-runner/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index 5170266438b6..bbc9d7d75fef 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -414,7 +414,7 @@ in
           imageFile = jobImages.${name};
           image = "${imageNames.${name}}:latest";
           extraOptions = [
-            "--docker-volumes-from"
+            "--volumes-from"
             "nix-daemon-container:ro"
           ];
           dependsOn = [ "nix-daemon-container" ];
