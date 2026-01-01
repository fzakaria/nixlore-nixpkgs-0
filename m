From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 17:44:38 +0000
Message-ID: <470407.c3703940238@nixpkgs.nixlore.dev>
In-Reply-To: <470407@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#issuecomment-3703940238
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched my desktop environment from GNOME to COSMIC, and the issue has been resolved. The problem appears to have been related to my gnome-keyring configuration.

Running `pass-cli` now successfully stores credentials in the session keyring:
```
 > keyctl show
Session Keyring
 926959038 --alswrv      0     0  keyring: _ses
 474721133 ---lswrv      0 65534   \_ keyring: _uid.0
 238008255 --alswrv   1000   100   \_ user: keyring-rs:cli-local-key@ProtonPassCLI
  99513628 ---lswrv   1000 65534   \_ keyring: _persistent.1000
 238008255 --alswrv   1000   100   |   \_ user: keyring-rs:cli-local-key@ProtonPassCLI
 199062391 ----s-rv      0     0   \_ user: invocation_id
```
