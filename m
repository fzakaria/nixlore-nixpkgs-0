From: "Dan McArdle" <d@nmcardle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zwave-js: Add more detail to the description of `settings`
Date: Wed, 29 Oct 2025 02:13:11 +0000
Message-ID: <456647.patch.b6fd2616734a@nixpkgs.nixlore.dev>
In-Reply-To: <456647@nixpkgs.nixlore.dev>
References: <456647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456647/commits/b6fd2616734a43052e5c5deb23f5482cd3f6c1e6
X-GitHub-Login: dmcardle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/home-automation/zwave-js.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
index ab5deeefecd2..2ac084aa41a9 100644
--- a/nixos/modules/services/home-automation/zwave-js.nix
+++ b/nixos/modules/services/home-automation/zwave-js.nix
@@ -82,8 +82,19 @@ in
       };
       default = { };
       description = ''
-        Configuration settings for the generated config
-        file.
+        Configuration settings for the generated config file.
+
+        This config is combined with the contents of `secretsConfigFile` and
+        passed to zwave-js-server via `--config`. The project's README [1]
+        states that the config must follow the Z-Wave JS config format [2].
+
+        [1]: https://github.com/zwave-js/zwave-js-server/tree/master
+        [2]: https://zwave-js.github.io/node-zwave-js/#/api/driver?id=zwaveoptions
+
+        ::: {.warning}
+        Secrets should go in `secretsConfigFile`. The contents of `settings` is
+        written to the nix store, which is world-readable.
+        :::
       '';
     };
 
