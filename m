From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: add package to systemPackages
Date: Tue, 10 Nov 2026 12:53:11 +0000
Message-ID: <586079.patch.dbfb3f334ac1@nixpkgs.nixlore.dev>
In-Reply-To: <586079@nixpkgs.nixlore.dev>
References: <586079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586079/commits/dbfb3f334ac1dbc09bec205b5a200d22cf89539d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 5252b16d6099..0f750a9e2891 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -837,6 +837,8 @@ in
       wantedBy = [ "timers.target" ];
       timerConfig.OnCalendar = cfg.dump.interval;
     };
+
+    environment.systemPackages = [ cfg.package ];
   };
 
   meta.doc = ./forgejo.md;
