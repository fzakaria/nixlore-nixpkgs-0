From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 11:55:35 +0000
Message-ID: <556079.rc3894191009@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3894191009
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

im seeing the following in the test logs

since i don't know anything about nodebb i would assume there's something wrong with the config file:

```
vm-test-run-nodebb-postgres> machine # [   42.490072] nodebb-pre-start[1013]:  Error: EACCES: permission denied, open '/var/lib/nodebb/config.json'
vm-test-run-nodebb-postgres> machine # [   42.490708] nodebb-pre-start[1013]:     at async open (node:internal/fs/promises:697:25)
vm-test-run-nodebb-postgres> machine # [   42.491321] nodebb-pre-start[1013]:     at async Object.writeFile (node:internal/fs/promises:1317:14)
vm-test-run-nodebb-postgres> machine # [   42.491982] nodebb-pre-start[1013]:     at async install.save (/var/lib/nodebb/src/install.js:670:2)
vm-test-run-nodebb-postgres> machine # [   42.492718] nodebb-pre-start[1013]:     at async completeConfigSetup (/var/lib/nodebb/src/install.js:241:2)
vm-test-run-nodebb-postgres> machine # [   42.517277] nodebb-pre-start[1013]:     at async setupConfig (/var/lib/nodebb/src/install.js:188:2)
vm-test-run-nodebb-postgres> machine # [   42.517885] nodebb-pre-start[1013]:     at async install.setup (/var/lib/nodebb/src/install.js:625:3)
vm-test-run-nodebb-postgres> machine # [   42.518583] nodebb-pre-start[1013]:     at async Object.setup (/var/lib/nodebb/src/cli/setup.js:30:15)
vm-test-run-nodebb-postgres> machine # [   42.537427] systemd[1]: nodebb.service: Control process exited, code=exited, status=1/FAILURE
vm-test-run-nodebb-postgres> machine # [   42.540243] systemd[1]: nodebb.service: Failed with result 'exit-code'.
vm-test-run-nodebb-postgres> machine # [   42.542478] systemd[1]: Failed to start NodeBB.
```
