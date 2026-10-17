From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: validate `extraApps` nextcloud version support
Date: Sat, 17 Oct 2026 08:52:32 +0000
Message-ID: <574937.r5557100374@nixpkgs.nixlore.dev>
In-Reply-To: <574937@nixpkgs.nixlore.dev>
References: <574937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574937#pullrequestreview-5557100374
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can happen when you have apps that aren't packaged here. While I agree that sending those things here is usually better, I think having custom & experimental stuff lying around is also a valid thing. Actually, I find it quite nice that it's much easier to test patches of apps than it is (to my knowledge) in upstream Nextcloud. For example, before I switched to OIDC in my infra, I had SAML group mapping patched on top of user_saml running like this.

That being said, it is a corner case and I'm not a fan of this amount of bash code.
I'm not a fan of programming language discussions, but once you have to pull out the bigger guns from coreutils, I believe that you're out of what you should be doing with Bash.

So my proposal would be to port this to Python, that thing even has an XML reader in its stdlib. And for version compare you can import https://github.com/pypa/packaging.
