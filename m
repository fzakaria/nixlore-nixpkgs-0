From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-darcs: fix tag JSON output error
Date: Tue, 11 Nov 2025 15:34:25 +0000
Message-ID: <460691.patch.04725cf5f772@nixpkgs.nixlore.dev>
In-Reply-To: <460691@nixpkgs.nixlore.dev>
References: <460691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460691/commits/04725cf5f772f36d47eb63c531f28a95dd87f428
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/nix-prefetch-darcs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
index 85b132210232..abe9b0199d6a 100755
--- a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
+++ b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
@@ -164,7 +164,7 @@ cat <<EOF
 	"repository": $(json_escape "$repository"),
 EOF
 if [ -n "$tag" ]; then cat <<EOF
-	"tag": "$(json_escape "$tag")",
+	"tag": $(json_escape "$tag"),
 EOF
 elif [ -n "$darcs_hash" ]; then cat <<EOF
 	"darcs-hash": $(json_escape "$darcs_hash"),
