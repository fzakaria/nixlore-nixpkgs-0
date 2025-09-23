From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: `declarativePlugins` doesn't work with a read-only nix store
Date: Tue, 23 Sep 2025 08:51:09 +0000
Message-ID: <445194.c3323006989@nixpkgs.nixlore.dev>
In-Reply-To: <445194@nixpkgs.nixlore.dev>
References: <445194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445194#issuecomment-3323006989
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using microvm.nix and thus mounting /nix read-only, the declarativePlugins option doesn't seem to work with a read-only store,

I think there's a misunderstanding, the store is under __all__ circumstances read-only. It __must never__ be written to built store-paths (despite some programs try to do so).

So in other words, this looks like a packaging-bug nonetheless.

The problem is that Grafana attempts to install the default drilldown apps. I documented a while ago that you have to install those  by yourself in `declarativePlugins`, but missed that Grafana is actually trying to override this. So I agree it's a bug I should take a look at.

That being said, can you share what's the goal _you_ wanted to achieve? Asking, because I may be able to help you find a workaround in the meantime.
