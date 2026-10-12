From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/48] grafana: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:21 +0000
Message-ID: <573073.patch.8649c323b533@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/8649c323b533133fce26be507572ab725642dc30
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 02e0b0dba9d0..f3ed73fb83b5 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -79,7 +79,7 @@ buildGoModule (finalAttrs: {
     moreutils
     removeReferencesTo
     # required to run old node-gyp
-    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.distutils ]))
+    (python3.withPackages (ps: [ ps.distutils ]))
     faketty
     nodejs
     yarn-berry_4
