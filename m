From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ory: define build flags
Date: Sun, 01 Mar 2026 01:29:20 +0000
Message-ID: <495383.patch.f5f0002985b6@nixpkgs.nixlore.dev>
In-Reply-To: <495383@nixpkgs.nixlore.dev>
References: <495383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495383/commits/f5f0002985b601efc64b65b06e297a8ee88c1c55
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add buildinfo flags

Resolves: NixOS/nixpkgs#495374
---
 pkgs/by-name/or/ory/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
index 4028fe1b2f04..6dd0f86d3170 100644
--- a/pkgs/by-name/or/ory/package.nix
+++ b/pkgs/by-name/or/ory/package.nix
@@ -25,6 +25,11 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 1;
 
+  ldflags = [
+    "-X=github.com/ory/cli/buildinfo.Version=v${finalAttrs.version}"
+    "-X=github.com/ory/cli/buildinfo.GitHash=${finalAttrs.src.rev}"
+  ];
+
   tags = [
     "sqlite"
   ];
