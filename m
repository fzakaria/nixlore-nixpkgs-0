From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] dotnet/update.nix: fix gpg in nix-shell
Date: Thu, 13 Nov 2025 13:24:48 +0000
Message-ID: <461246.patch.dd850b478b29@nixpkgs.nixlore.dev>
In-Reply-To: <461246@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246/commits/dd850b478b29e932702353bad1a03a1136468c7b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index b3c59d020bd0..d92fc987cbba 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -97,7 +97,8 @@ writeScript "update-dotnet-vmr.sh" ''
       read releaseUrl
       read sigUrl
 
-      tmp="$(mktemp -d)"
+      # TMPDIR might be really long, which breaks gpg
+      tmp="$(TMPDIR=/tmp mktemp -d)"
       trap 'rm -rf "$tmp"' EXIT
 
       cd "$tmp"
