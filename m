From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: don't check config
Date: Sat, 06 Jun 2026 15:26:07 +0000
Message-ID: <512679.c4639420952@nixpkgs.nixlore.dev>
In-Reply-To: <512679@nixpkgs.nixlore.dev>
References: <512679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512679#issuecomment-4639420952
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the problem here is haproxy check config happens in during service start up

other `checkConfig` knobs take effect before the service starts as a part of the system closure building.

e.g.

https://github.com/NixOS/nixpkgs/blob/718915dd0a346950e4f6e3c4fcce4bc95cd28485/nixos/modules/services/monitoring/prometheus/default.nix#L45

https://github.com/NixOS/nixpkgs/blob/8ea12e271abba87e82c41a7a424c813bae178891/nixos/modules/services/networking/bird.nix#L86
