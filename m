From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gonic: Set PrivateTmp=true for new go-sqlite3 behavior
Date: Mon, 07 Sep 2026 08:25:47 +0000
Message-ID: <560799.patch.69919972144a@nixpkgs.nixlore.dev>
In-Reply-To: <560799@nixpkgs.nixlore.dev>
References: <560799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560799/commits/69919972144acf525b7d1fdff78b5a43f480e53a
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running migrations, the go-sqlite3 library used in v0.22.0 will now open files with names like /tmp/1418313342.db; without a tmp directory, that fails and causes errors on startup of the gonic service.

Giving the unit a private /tmp directory fixes this issue.

(cherry picked from commit b3b5f2033ba2503742e2db7573d7421319468e61)
Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 nixos/modules/services/audio/gonic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index da259d6957d9..d1b150b6501f 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -93,6 +93,7 @@ in
         ];
         RestrictNamespaces = true;
         PrivateDevices = true;
+        PrivateTmp = true;
         PrivateUsers = true;
         ProtectClock = true;
         ProtectControlGroups = true;
