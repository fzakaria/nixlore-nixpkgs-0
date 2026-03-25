From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 22:47:24 +0000
Message-ID: <446307.c4130325194@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130325194
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding a previous comment, I don't see (maybe I'm missing something ?) any use in using DynamicUser while providing a user at the same time, but it adds complexity, so as far as my understanding goes, I'm in support of just letting it go.

BTW watch out for your formatting / linting, the CI is rejecting it.

With lastest changes and deleting etc and var prior, I got:

```
mars 25 23:42:46 mjolnir systemd[1]: Starting CrowdSec setup service...
░░ Subject: A start job for unit crowdsec-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-setup.service has begun execution.
░░ 
░░ The job identifier is 28306.
mars 25 23:42:46 mjolnir (chown)[333089]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 25 23:42:46 mjolnir (chmod)[333120]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 25 23:42:46 mjolnir crowdsec-setup[333144]: Creating directories...
mars 25 23:42:46 mjolnir crowdsec-setup[333144]: Installing notification plugins...
mars 25 23:42:46 mjolnir crowdsec-setup[333144]: Creating files...
mars 25 23:42:46 mjolnir crowdsec-setup[333144]: Updating hub...
mars 25 23:42:46 mjolnir crowdsec-setup[333239]: level=warning msg="Failed to check last modified: failed to make HEAD request for https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json: Head \"https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json\": dial tcp: lookup cdn-hub.crowdsec.net: no such host" url="https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json"
mars 25 23:42:46 mjolnir crowdsec-setup[333239]: Downloading /var/lib/crowdsec/data/hub/.index.json
mars 25 23:42:46 mjolnir crowdsec-setup[333239]: Error: cscli hub update: failed to update hub: failed http request for https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json: Get "https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json": dial tcp: lookup cdn-hub.crowdsec.net: no such host
mars 25 23:42:46 mjolnir systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
````

I manually restarted crowdsec-config and all went well.

However updating again after that stays blocked:

```
[agenix] chowning...
setting up /etc...
Setting up osinfo database...
osinfo database setup finished
reloading user units for gaj...
restarting sysinit-reactivation.target
⏱ 2m5s
```
