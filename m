From: "foegra" <github@edvard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k3s: note the initContainer gap in the Longhorn Jobs policy example
Date: Thu, 03 Dec 2026 21:59:33 +0000
Message-ID: <597227.patch.7bf81bf3d172@nixpkgs.nixlore.dev>
In-Reply-To: <597227@nixpkgs.nixlore.dev>
References: <597227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597227/commits/7bf81bf3d17254ab73118e94657db270ceff67f5
X-GitHub-Login: foegra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/k3s/docs/examples/STORAGE.md             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
index 603934f54bfa..4671fb98ed3c 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/STORAGE.md
@@ -111,6 +111,8 @@ spec:
             : []
 ---
 # Longhorn's backup/restore work runs as Jobs: same injection, pod-template paths.
+# Longhorn's own Jobs have no initContainers; if yours do, add the two initContainer
+# mutations from the Pod policy above against /spec/template/spec/initContainers.
 apiVersion: policies.kyverno.io/v1
 kind: MutatingPolicy
 metadata:
