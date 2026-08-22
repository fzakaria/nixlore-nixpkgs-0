From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minikube: let the kubectl package win $out/bin/kubectl
Date: Sat, 22 Aug 2026 04:34:55 +0000
Message-ID: <555289.patch.0d34f3091831@nixpkgs.nixlore.dev>
In-Reply-To: <555289@nixpkgs.nixlore.dev>
References: <555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555289/commits/0d34f30918312ac79da6d36c5020969b812748d0
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installPhase symlinks $out/bin/kubectl to the minikube binary, which acts as
kubectl when argv[0] says so. That path collides with the kubectl package, so
installing both into one buildEnv aborts the build, which is a normal thing to
want: kubectl is the standalone tool and minikube's copy exists only for
`minikube kubectl`.

buildEnv already resolves this class of conflict. Its builder skips a colliding
path from the lower-priority package and only aborts when the two priorities
are equal, so putting minikube one step below kubectl hands the real kubectl
the path, while installing minikube alone still yields its own bin/kubectl.
inetutils uses the same relative form against util-linux.

meta-only, so minikube does not rebuild.

Fixes #551845

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/mi/minikube/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index af3206d413a1..54fbd590570f 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  kubectl,
   pkg-config,
   which,
   libvirt,
@@ -114,6 +115,10 @@ buildGoModule (finalAttrs: {
     description = "Tool that makes it easy to run Kubernetes locally";
     mainProgram = "minikube";
     license = lib.licenses.asl20;
+    # installPhase symlinks $out/bin/kubectl to minikube, which acts as kubectl when
+    # argv[0] says so. That collides with the kubectl package, and anyone installing
+    # both alongside each other wants the real kubectl to win.
+    priority = (kubectl.meta.priority or lib.meta.defaultPriority) + 1;
     maintainers = with lib.maintainers; [
       vdemeester
       atkinschang
