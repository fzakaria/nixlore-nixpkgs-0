From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuhaiin: fix build with Go 1.23+
Date: Tue, 05 May 2026 08:21:36 +0000
Message-ID: <516775.patch.53721490a1a5@nixpkgs.nixlore.dev>
In-Reply-To: <516775@nixpkgs.nixlore.dev>
References: <516775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516775/commits/53721490a1a5b3abb5349df4947ec5b42efed0ba
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yuhaiin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/yu/yuhaiin/package.nix b/pkgs/by-name/yu/yuhaiin/package.nix
index 5bca7ee2b44c..38b91eadb600 100644
--- a/pkgs/by-name/yu/yuhaiin/package.nix
+++ b/pkgs/by-name/yu/yuhaiin/package.nix
@@ -28,6 +28,9 @@ buildGoModule (finalAttrs: {
     [
       "-s"
       "-w"
+      # pkg/net/proxy/websocket/x uses //go:linkname to access net/http.putBufioWriter,
+      # which Go 1.23+ restricts without a matching linkname on the stdlib side.
+      "-checklinkname=0"
       "-X ${module}/version.Version=v${finalAttrs.version}"
       "-X ${module}/version.GitCommit=${finalAttrs.src.rev}"
       "-X ${module}/version.BuildDate=unknown"
