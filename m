From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Wed, 17 Sep 2025 13:00:44 +0000
Message-ID: <443167.c3302899010@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#issuecomment-3302899010
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably mean this part:
```nix
      ++ lib.optionals (cfg.settings.capi.credentialsFile != null) [
        ''
          if ! grep -q password "${cfg.settings.capi.credentialsFile}" ]; then
            ${lib.getExe cscli} capi register
          fi
        ''
      ]
```
right?

But if I'm seeing that correctly, unless you have `settings` empty, the default value for `capi` is `{}`.
Hm... do you mean that the check with `!= null` doesn't work if `credientialsFile` isn't set?
