From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanoid: require the defaults path substitution to match
Date: Thu, 19 Nov 2026 20:56:02 +0000
Message-ID: <590594.patch.84fa724845ff@nixpkgs.nixlore.dev>
In-Reply-To: <590594@nixpkgs.nixlore.dev>
References: <590594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590594/commits/84fa724845ffa3789be3add915ddbf83c7361b53
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sa/sanoid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sanoid/package.nix b/pkgs/by-name/sa/sanoid/package.nix
index 85d0465139ef..a0f00489d809 100644
--- a/pkgs/by-name/sa/sanoid/package.nix
+++ b/pkgs/by-name/sa/sanoid/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp sanoid.defaults.conf "$out/etc/sanoid/sanoid.defaults.conf"
     # Hardcode path to default config
     substitute sanoid "$out/bin/sanoid" \
-      --replace "\$args{'configdir'}/sanoid.defaults.conf" "$out/etc/sanoid/sanoid.defaults.conf"
+      --replace-fail "\$args{'configdir'}/sanoid.defaults.conf" "$out/etc/sanoid/sanoid.defaults.conf"
     chmod +x "$out/bin/sanoid"
     # Prefer ZFS userspace tools from /run/booted-system/sw/bin to avoid
     # incompatibilities with the ZFS kernel module.
