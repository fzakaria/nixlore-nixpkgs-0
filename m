From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] butterfly: enable strictDeps, structuredAttrs for runCommand
Date: Sun, 13 Sep 2026 16:10:33 +0000
Message-ID: <562933.patch.7b6835b859fc@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/7b6835b859fcf1f7965625900ad8cba345938cb4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 4ad3e4a05c1d..5e57df137fba 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -38,6 +38,8 @@ flutter344.buildFlutterApplication {
       runCommand "pubspec.lock.json"
         {
           inherit src;
+          strictDeps = true;
+          __structuredAttrs = true;
           nativeBuildInputs = [ yq-go ];
         }
         ''
