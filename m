From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: always attempt to restart these services
Date: Tue, 01 Sep 2026 07:59:24 +0000
Message-ID: <555066.rc3901998040@nixpkgs.nixlore.dev>
In-Reply-To: <555066.rc3900926922@nixpkgs.nixlore.dev>
References: <555066@nixpkgs.nixlore.dev> <555066.rc3900926922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555066#discussion_r3901998040
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix

I believe the `wants` dependency to this unit on the `crowdsec-firewall-bouncer` should pull this service into every attempt-to-start-transaction.

But overall a good question, this is relatively flaky as is, there are many situations where I'm not sure whether this whole setup would work in a resilient fashion, like if the stale apiKeyFile was present, allowing the bouncer itself to start, but bouncer was no longer registered...
