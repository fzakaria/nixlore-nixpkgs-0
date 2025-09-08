From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] fix: correct systemd service name for job images
Date: Mon, 08 Sep 2025 09:47:08 +0000
Message-ID: <441161.patch.7b3047b58610@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/7b3047b586102458e043673987bba6a59c951ac8
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner/podman-runner/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index d13b207a9484..71099394b3f9 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -355,7 +355,7 @@ in
     //
       # Workaround to add the job images to the registry.
       (lib.concatMapAttrs (name: image: {
-        "container-${name}" = {
+        "${name}-container" = {
           imageFile = jobImages.${name};
           image = "${imageNames.${name}}:latest";
           cmd = [ "true" ];
