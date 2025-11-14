From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] dotnet/update.nix: fix gpg in nix-shell
Date: Fri, 14 Nov 2025 20:30:54 +0000
Message-ID: <461696.patch.45feb99781e0@nixpkgs.nixlore.dev>
In-Reply-To: <461696@nixpkgs.nixlore.dev>
References: <461696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461696/commits/45feb99781e0e9e49131e9ab6f81f30322517341
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd850b478b29e932702353bad1a03a1136468c7b)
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
