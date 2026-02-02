From: "slavachertanovo" <slavachertanovo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Mon, 02 Feb 2026 12:20:28 +0000
Message-ID: <444604.c3834797326@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-3834797326
X-GitHub-Login: slavachertanovo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, i ve checked yggdrasil's upstream documentation one more time.
Here is the brief recap from Ygg documentation about any secret's management i`ve spotted. No more any other secret's leak problem observed. 
======================== 

Each Peer, Listen or MulticastInterfaces may have "password" as parameter alongs with other documented parameters like:

for Peer

password=PASSWORD
key=PUBLICKEY
maxbackoff=DURATION
sni=domainname.com

For MulticastInterfaces

Regex
Beacon
Listen
Port
Password
Priority 

and for Listen is the only "password" as available parameter. 

======================== 

So, what have we now:

Yes, we have a problem with configFile making module way less useful as everything is hardcoded as secret. 
Yes, we still have a regression if this module will land in 26.05 and i`ve talk to people, it's not only i who dont like it, but it's not a big deal until it's not in stable. 
We have two ways for fixing this problem, the right one, whic is less controllable as it's not 100% clear patches will be merged or merged fast enough to help with module


======================== 

What we can do:

First available option is only to try semi-vibe code patch upstream and expect it to be merged soon, than write the module with it. 
(Upstream already have ticked about it and it's not moving for more than 2 years.)

Second one is to make weird nixos magic for sewing config like it's already made in some modules like hostapd. But it wont be easy (at least for me) as it's not the only place where secrets exists. 

Now in module we have multiple places where "password" may be set, each of them goes to the store. 

services.yggdrasil.settings 
services.yggdrasil.settings.Listen 
services.yggdrasil.settings.Peers 

========================

About getting back configFile. I am sure we need to get it back.
There is no harm if it's not needed.
And it's useful in two cases:
1)Save current users from probmles.
2)Prevent any next changes in Upstream YGG to render module 100% useless. What if any new place with password will appear in config? 
We already have in in wireguard intentionally to allow use unmodified wg.conf file.
It's also available in nftables as networking.nftables.rulesetFile just to have a regular ruleset.
We live in real world and cannot nixify anything. 

What i am personally planing to do:
0. I wont warrant i ll be successful with both of these tasks.
1. i am looking to check original go code and if it possible to add loadable secrets. As soon it's already have code for loading separate key, it's looks like there is a short way to reuse it. 
2. adding back configFile is okay option and often may be used as backup option when nixpkgs maintainers not fast enough to fix modules. I ll also look what i can do.
