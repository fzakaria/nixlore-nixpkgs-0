From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 22 Apr 2026 13:23:58 +0000
Message-ID: <487367.c4296563368@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4296563368
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PatrickDaG 

Apologies, I've been out sick for the past month. I'm back now have been working on/testing this for the past couple days. I've addressed your comments and tested this module on my personal VPS which runs my own self-hosted NetBird instance. I found (and fixed) the following issues: 

1. Relay package default was wrong: relay.nix defaulted to pkgs.netbird (client) instead of pkgs.netbird-relay. The binary netbird-relay didn't exist in the client package. Added it.

2. Embedded IDP used invalid ManagerType = "integrated" when enabled: Embedded IDP should in fact use ManagerType "none" so changed it to that. 
                                                          
3. Relay had no metricsPort option: It silently bound to 9090 which conflicting with management's default metrics port. Added a configurable metricsPort (default 9091).

Other than that, everything is working well - I can connect clients, connect to and pass traffic via Relay, access the dashboard and change settings etc. 

Here's the basic config that uses the new module. I've commented what needs replacing should anyone want to test it themselves: https://gist.github.com/shuuri-labs/2aeb3a7229723620375a1396765d513a
