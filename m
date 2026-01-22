From: "lschuetze" <lschuetze@mpi-sws.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sabnzbd: remove intermediate tmpfile once done
Date: Thu, 22 Jan 2026 10:24:00 +0000
Message-ID: <482639.patch.3b80034a8b71@nixpkgs.nixlore.dev>
In-Reply-To: <482639@nixpkgs.nixlore.dev>
References: <482639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482639/commits/3b80034a8b716986b0da1b5d659157b27f9b6317
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sabnzbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index e33e757f2643..9dd01172b557 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -541,6 +541,8 @@ in
             -o '${cfg.user}' -g '${cfg.group}' \
             "$tmpfile" \
             ${iniPathQuoted}
+
+          rm "$tmpfile"
         '';
       };
 
