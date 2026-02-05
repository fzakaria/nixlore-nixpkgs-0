From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 05 Feb 2026 20:38:31 +0000
Message-ID: <446307.c3856065327@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3856065327
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently a bit unsure how cscli capi register works. Should it be expected that the module does that automatically or is the current behaviour fine (the user needs to create the file on their own)?

It populates `online_api_credentials.yaml` without any issue:

```
févr. 05 21:09:55 aero-server crowdsec-setup[873420]: No local online API credentials created. Registering...
févr. 05 21:09:56 aero-server crowdsec-setup[874125]: level=info msg="Successfully registered to Central API (CAPI)"
févr. 05 21:09:56 aero-server crowdsec-setup[874125]: level=info msg="Central API credentials written to '/var/lib/crowdsec/online_api_credentials.yaml'"
févr. 05 21:09:56 aero-server crowdsec-setup[874125]: level=warning msg="Run 'sudo systemctl reload crowdsec' for the new configuration to be effective."
```

and I believe it is needed for the next step (enrol):

```
févr. 05 21:09:56 aero-server crowdsec-setup[873420]: Enrolling to the online console...
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="manual set to true"
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="context set to true"
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="Enabled manual : Forward manual decisions to the console"
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="Enabled tainted : Forward alerts from tainted scenarios to the console"
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="Enabled context : Forward context with alerts to the console"
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="Watcher successfully enrolled. Visit https://app.crowdsec.net to accept it."
févr. 05 21:09:57 aero-server crowdsec-setup[874174]: level=info msg="Please restart crowdsec after accepting the enrollment."
```

EDIT

> It populates `online_api_credentials.yaml` without any issue:

...in [my PR](https://github.com/TornaxO7/nixpkgs/pull/5/changes#diff-4f365c8f6bd5602ec89bacfbee562186a3b123a3c1f056d4b62b1a5c9cc71c4bR696). the condition to run it should be `! -s` instead of `-e`
