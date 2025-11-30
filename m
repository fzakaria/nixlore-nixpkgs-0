From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Sun, 30 Nov 2025 17:32:10 +0000
Message-ID: <451500.c3592910975@nixpkgs.nixlore.dev>
In-Reply-To: <451500@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#issuecomment-3592910975
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked, so your yq invocation gives me this:
```
[nix-shell:~]$ sudo yq '.appservice.hs_token' /var/lib/containers/lab/var/lib/mautrix-discord/config.yaml
"This value is generated when generating the registration"

[nix-shell:~]$ sudo yq '.appservice.as_token' /var/lib/containers/lab/var/lib/mautrix-discord/config.yaml
"This value is generated when generating the registration"
```
So it seems that `default_token` does not evaluate to `"This value is generated when generating the registration"`, which it should. So likely something with the escaping is not working as expected.
