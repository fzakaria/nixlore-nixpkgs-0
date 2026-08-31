From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 11:56:43 +0000
Message-ID: <556079.rc3894199130@nixpkgs.nixlore.dev>
In-Reply-To: <556079.rc3894191009@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.rc3894191009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3894199130
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
> @@ -0,0 +1,373 @@
> [...]
> +      unused = lib.filter (name: cfg.settings.database != name) [
> +        "mongo"
> +        "postgres"
> +        "redis"
> +      ];
> +      settings = lib.removeAttrs cfg.settings unused;
> +    in
> +    settingsFormat.generate "config.json" (

also

```
vm-test-run-nodebb-postgres> machine # [   68.467945] node[1192]: 2026-08-31T11:55:01.660Z [4567/1192] - error: [plugins] Error executing 'static:app.load' in plugin 'nodebb-plugin-web-push'
vm-test-run-nodebb-postgres> machine # [   68.469405] node[1192]: Error: Vapid subject is not an https: or mailto: URL. http://localhost:4567
vm-test-run-nodebb-postgres> machine # [   68.470349] node[1192]:     at Object.validateSubject (/var/lib/nodebb/node_modules/web-push/src/vapid-helper.js:85:11)
vm-test-run-nodebb-postgres> machine # [   68.471418] node[1192]:     at WebPushLib.setVapidDetails (/var/lib/nodebb/node_modules/web-push/src/web-push-lib.js:59:17)
vm-test-run-nodebb-postgres> machine # [   68.472557] node[1192]:     at assertVapidConfiguration (/var/lib/nodebb/node_modules/nodebb-plugin-web-push/library.js:65:10)
vm-test-run-nodebb-postgres> machine # [   68.473916] node[1192]:     at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
vm-test-run-nodebb-postgres> machine # [   68.477135] node[1192]:     at async plugin.init [as method] (/var/lib/nodebb/node_modules/nodebb-plugin-web-push/library.js:33:2)
vm-test-run-nodebb-postgres> machine # [   68.478782] node[1192]:     at async Object.fireStaticHook [as static] (/var/lib/nodebb/src/plugins/hooks.js:241:4)
vm-test-run-nodebb-postgres> machine # [   68.480441] node[1192]:     at async Hooks.fire (/var/lib/nodebb/src/plugins/hooks.js:111:17)
vm-test-run-nodebb-postgres> machine # [   68.481586] node[1192]:     at async Plugins.reloadRoutes (/var/lib/nodebb/src/plugins/index.js:150:2)
vm-test-run-nodebb-postgres> machine # [   68.482904] node[1192]:     at async module.exports (/var/lib/nodebb/src/routes/index.js:149:2)
vm-test-run-nodebb-postgres> machine # [   68.484269] node[1192]:     at async initializeNodeBB (/var/lib/nodebb/src/webserver.js:132:2)
```
