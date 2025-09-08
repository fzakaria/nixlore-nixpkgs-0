From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] fix: add comment how to obtain these files
Date: Mon, 08 Sep 2025 09:47:02 +0000
Message-ID: <441161.patch.a2c4161b4552@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/a2c4161b4552c398ee26a4f0e2fe603a9d0bd740
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner/podman-runner/root/README.md | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/root/README.md b/nixos/tests/gitlab/runner/podman-runner/root/README.md
index ccd5b0474792..ea1ae8b6a9f9 100644
--- a/nixos/tests/gitlab/runner/podman-runner/root/README.md
+++ b/nixos/tests/gitlab/runner/podman-runner/root/README.md
@@ -1,4 +1,11 @@
 # Content
 
 These are some files which are copied to the image in the runner needed for
-`buildah` (`podman`).
+`buildah` (`podman`):
+
+```bash
+podman create --name temp-buildah quay.io/buildah/stable:latest
+podman cp temp-buildah:/etc/containers ./etc/
+find ./etc -type d -empty -delete
+podman container rm temp-buildah
+```
