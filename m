From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] fix: add images to registry on startup
Date: Mon, 08 Sep 2025 09:47:11 +0000
Message-ID: <441161.patch.b0fa85fcece9@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/b0fa85fcece9a40af37bf70260ceb07139b8f7ef
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner/podman-runner/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index bb71e44fbd9a..5170266438b6 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -413,6 +413,11 @@ in
         "${name}-container" = {
           imageFile = jobImages.${name};
           image = "${imageNames.${name}}:latest";
+          extraOptions = [
+            "--docker-volumes-from"
+            "nix-daemon-container:ro"
+          ];
+          dependsOn = [ "nix-daemon-container" ];
           cmd = [ "true" ];
         };
       }) jobImages);
