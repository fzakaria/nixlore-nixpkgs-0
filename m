From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: fix urllib3 override
Date: Mon, 18 Aug 2025 18:21:31 +0000
Message-ID: <434786.patch.5b6153aa6371@nixpkgs.nixlore.dev>
In-Reply-To: <434786@nixpkgs.nixlore.dev>
References: <434786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434786/commits/5b6153aa63716bacc6f5cc5c3e6bda057fbc894d
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305091539
---
 pkgs/by-name/aw/awscli2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 3a0b12557d17..451bb46c7de1 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -53,6 +53,7 @@ let
           build-system = with final; [
             setuptools
           ];
+          postPatch = null;
           src = prev.src.override {
             inherit version;
             hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
