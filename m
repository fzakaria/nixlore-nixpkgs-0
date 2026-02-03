From: "wolffcatskyy" <wolffcatskyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Tue, 03 Feb 2026 20:25:48 +0000
Message-ID: <486054.c3843479349@nixpkgs.nixlore.dev>
In-Reply-To: <486054@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#issuecomment-3843479349
X-GitHub-Login: wolffcatskyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @gaelj — really cool to see this getting packaged for NixOS! Thanks for putting in the work on the systemd service/timer integration.

A couple of things that might be useful:

1. **v2.0.0 is out** with 36 feeds (up from 28) and ~120k+ unique IPs. The LAPI mode might be worth exposing as a module option since it avoids the Docker dependency entirely.

2. There are two companion projects that complete the CrowdSec + UniFi stack if you're interested in packaging those too:
   - **[crowdsec-unifi-bouncer](https://github.com/wolffcatskyy/crowdsec-unifi-bouncer)** — Applies CrowdSec ban decisions as firewall rules on UniFi gateways (UDM/UDR/USG) via the UniFi API
   - **[crowdsec-unifi-parser](https://github.com/wolffcatskyy/crowdsec-unifi-parser)** — Log parser that feeds UniFi firewall logs into CrowdSec for detection

Together they give you: threat feed import → CrowdSec detection → UniFi enforcement, all without touching the gateway filesystem.

Happy to make any upstream changes to make packaging easier. Let me know if you need anything!
