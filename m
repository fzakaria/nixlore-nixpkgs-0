From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Mon, 19 Oct 2026 14:27:26 +0000
Message-ID: <573955.c6269618228@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6269618228
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @spacefrogg I have successfully compiled the hello CLI and the factor GUI for MacOS.
> 
> I love reading about this, but since I don't use Nix this way, I stand by for directions on things to improve. Please feel free to point me at hassles I can improve in our upstream.

Could you have a look into the [workdir-0.99-pre.patch](../blob/master/pkgs/development/compilers/factor-lang/workdir-0.99-pre.patch)? The Factor source tree is immutable under Nix. Right now, the patch just hard codes the `resource:work` path to `/var/lib/factor`. Any idea how some (build-time) flexibility can be introduced here? This is just a minor issue, though, as in the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-factor-scaffolding) I currently suggest to use `~/.factor-roots` and `scaffold-vocab` to put scaffolded vocabularies at user-defined places. So, maybe highlighting this in the Factor manual would be the even better option overall.
