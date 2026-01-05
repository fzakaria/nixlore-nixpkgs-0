From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromGithub: use fetchgit when postCheckout is not an empty string
Date: Mon, 05 Jan 2026 17:01:07 +0000
Message-ID: <477213.patch.fba38cf69321@nixpkgs.nixlore.dev>
In-Reply-To: <477213@nixpkgs.nixlore.dev>
References: <477213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477213/commits/fba38cf6932178db2838552cb1ebd705a453af71
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://github.com/NixOS/nixpkgs/pull/465497 it's possible
to specify `postCheckout` to perform actions after repo is fetched but
before `.git` is deleted.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/build-support/fetchgithub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index a08f6d5de12b..288a10b95a4b 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -15,6 +15,7 @@ let
     fetchLFS = false;
     forceFetchGit = false;
     leaveDotGit = null;
+    postCheckout = "";
     rootDir = "";
     sparseCheckout = null;
   };
