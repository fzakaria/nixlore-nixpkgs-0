From: "covert8" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Wed, 03 Jun 2026 19:59:45 +0000
Message-ID: <501959.c4616229292@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4616229292
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we perhaps do something similar to networking.nftables.preCheckRuleset?
This is what i use it for:
`  preCheckRuleset = ''
    sed -i 's/devices = {.*}/devices = { lo }/' ruleset.conf
    sed -i 's/meta skgid "privoxy"/meta skgid "root"/g' ruleset.conf
  '';
`

This gives me best of both world; general rules still get checked but the couple problematic lines i can fix
