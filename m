From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Sun, 24 Aug 2025 20:48:58 +0000
Message-ID: <425923.r3149491634@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#pullrequestreview-3149491634
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see that you have participated in the [ensure* RFC](https://github.com/NixOS/nixpkgs/issues/206467) in the past and so you're probably aware of the controversial nature of ensure-style options.

I see that users can opt in to fully declarative management, where undeclared users/groups are deleted. What about undeclared fields?

For better or worse, upstream has grown support for a bootstrap script, so it's only proper we support it in the module as well. However, in addition to the in-line comments, I'd ask for two changes:

- Move all of the inputs for the bootstrap script under `services.lldap.bootstrap`
- Try to clarify naming and docs. Make sure, users know what they're dealing with

In general: I understand that the bootstrap script has just been added in the last minor release. How do you feel about leaving support for this downstream for a while, until we're sure that all the kinks have been ironed out?
