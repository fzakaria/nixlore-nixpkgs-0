From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pangolin: Badger plugin v1.2.0 unavailable
Date: Sun, 07 Jun 2026 10:49:49 +0000
Message-ID: <528964.c4642264174@nixpkgs.nixlore.dev>
In-Reply-To: <528964@nixpkgs.nixlore.dev>
References: <528964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528964#issuecomment-4642264174
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is weird.. I'm happy to either update the package myself (or accept a PR if you're up for it :) ) But I don't think the plugin version is at fault here.

> ERR Plugins are disabled because an error has occurred. error="unable to set up plugins environment: unable to install plugin badger: unable to download plugin github.com/fosrl/badger: failed to call service: Get \"https://plugins.traefik.io/public/download/github.com/fosrl/badger/v1.2.0\": dial tcp: lookup plugins.traefik.io on 8.8.4.4:53: dial udp 8.8.4.4:53: connect: `network is unreachable`" plugins=["badger"]

If the plugin was unavailable, I would expect a 404 from `https://plugins.traefik.io/public/download/github.com/fosrl/badger/v1.2.0`, which downloads just fine for me. Your error points to there being no route to `8.8.4.4:53` which is a google DNS service/server. 

This looks to me like a temporary networking failure to me. Can you reproduce this error by downgrading (removing the override in your config)?
