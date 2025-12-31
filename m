From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gerrit: Enable strictDeps and structuredAttrs
Date: Wed, 31 Dec 2025 23:30:20 +0000
Message-ID: <475734.patch.08eac1bc2b23@nixpkgs.nixlore.dev>
In-Reply-To: <475734@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734/commits/08eac1bc2b2380bf853f38a4fb45c856717d7c38
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/gerrit/generic.nix b/pkgs/by-name/ge/gerrit/generic.nix
index a49511c84c43..3dac7c181b80 100644
--- a/pkgs/by-name/ge/gerrit/generic.nix
+++ b/pkgs/by-name/ge/gerrit/generic.nix
@@ -12,6 +12,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gerrit";
   inherit version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${finalAttrs.version}.war";
     inherit hash;
