From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/readeck: copy config file to mutable place
Date: Thu, 13 Aug 2026 20:37:09 +0000
Message-ID: <552414.patch.b2d978f51eed@nixpkgs.nixlore.dev>
In-Reply-To: <552414@nixpkgs.nixlore.dev>
References: <552414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552414/commits/b2d978f51eed07785b804593e3b28184dc56bef4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent this failure:

```
ERROR: open /nix/store/...-readeck.toml: read-only file system
```

(cherry picked from commit af11c3d0c8cf6feca5003a595792163c60fd4446)
---
 nixos/modules/services/web-apps/readeck.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/readeck.nix b/nixos/modules/services/web-apps/readeck.nix
index 4c2c921b5a7c..45e1be487a08 100644
--- a/nixos/modules/services/web-apps/readeck.nix
+++ b/nixos/modules/services/web-apps/readeck.nix
@@ -66,7 +66,9 @@ in
         WorkingDirectory = "/var/lib/readeck";
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
         DynamicUser = true;
-        ExecStart = "${lib.getExe cfg.package} serve -config ${configFile}";
+        # readeck opens config.toml as writable in case it needs to add a secret key...
+        ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} --no-preserve=all ${configFile} config.toml";
+        ExecStart = "${lib.getExe cfg.package} serve -config config.toml";
         ProtectSystem = "full";
         SystemCallArchitectures = "native";
         MemoryDenyWriteExecute = true;
