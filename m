From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: init module
Date: Sat, 27 Sep 2025 21:08:55 +0000
Message-ID: <446106.c3342049724@nixpkgs.nixlore.dev>
In-Reply-To: <446106@nixpkgs.nixlore.dev>
References: <446106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446106#issuecomment-3342049724
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an option to automatically register the bouncer to the locally running CrowdSec service (enabled by default if `config.services.crowdsec.enable` is set).

I changed the naming of options from kebab-case to camelCase as it seems to be the most commonly used casing for modules options.

I tried to add module tests but I got stuck at the crowdsec-setup script trying to download from the hub, failing to do so, and thus making the service not start...
As this would require non-trivial work to be done on the crowdsec module, tests could be added at a later date once this problem has been fixed.
