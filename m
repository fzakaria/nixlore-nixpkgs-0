From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 14:13:37 +0000
Message-ID: <554800.c5371008739@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5371008739
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh good call, I didn't consider that this might not scale with the amount of local users on the instance but with the amount of federated users. The thing is, the module should work in a way so that not reading the release notes should always result in a functional system. An hour of downtime is still better than the service being guaranteed to crash because the migrations weren't applied.

So how about we add more precise NixOS release notes and make sure that mastodon-init-db never timeouts? Afaiu a oneshot service has `TimeoutStartSec=infinity` by default anyways, but maybe we should test this.
