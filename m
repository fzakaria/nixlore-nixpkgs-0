From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 08 Apr 2026 10:17:21 +0000
Message-ID: <446307.c4205521187@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4205521187
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### console.yaml clobbered on every boot — enrollKeyFile doesn't restore flags for already-enrolled engines
The setup script unconditionally overwrites console.yaml on every start:

line 727
`install ${cfg.package}/share/crowdsec/config/console.yaml ${cfg.settings.config.api.server.console_path}`
This resets console feature flags (manual, context, tainted) to their defaults (off) on every boot.

The enrollKeyFile option is meant to fix this, but the enroll command (line 763) doesn't pass `--overwrite`:

`cscli console enroll "$(<"$CREDENTIALS_DIRECTORY/enrollKeyFile")" --name ${cfg.name}`
For an already-enrolled engine this is a no-op — CrowdSec warns `"Instance already enrolled. You can use '--overwrite' to force enroll"` and leaves the clobbered flags untouched.

Adding` --overwrite` fixes the local flags but triggers a server-side re-enrollment on app.crowdsec.net that requires manual dashboard approval on every boot — also not ideal.

Current manual workaround: a postStart on crowdsec-setup.service that re-enables the flags directly:
```
cscli console enable manual || true
cscli console enable context || true
```
