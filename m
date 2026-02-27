From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] nixos/kopia/repository: bind filesystem-repo path with RequiresMountsFor
Date: Fri, 27 Feb 2026 16:46:18 +0000
Message-ID: <494870.patch.4298bb649612@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/4298bb6496128feda3a54e41fc83f5847e4f0c5c
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/kopia/repository-service.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 6dee92c58878..43028de6606b 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -523,6 +523,9 @@ in
               "/var/lib/kopia/${name}"
             ]
             ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+            RequiresMountsFor = lib.optional (
+              backup.repository ? filesystem
+            ) backup.repository.filesystem.path;
           }
           // {
             RemainAfterExit = true;
