From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Tue, 06 Jan 2026 16:07:18 +0000
Message-ID: <474559.c3715291290@nixpkgs.nixlore.dev>
In-Reply-To: <474559@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559#issuecomment-3715291290
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, the best NixOS modules, are those with simply a `settings` option or `environment` option, and doesn't try to be a source of truth, as it leaves the official docs be that instead.

I'm not sure what you're getting at here. We do have a simple `settings` key. We are just documenting some of the settings, that lldap provides. That's what the `freeformType` allows. We are not redeclaring or forwarding anything, right now you can 100% go by upstream documentation.

That's why I didn't want us to re-interpret any of the env variables, because that would deviate from having "simply a `settings` option or `environment` option", by adding systemd credentials support that does not exist in lldap upstream, thus can not be discovered in upstream docs.

So since systemd credential support is not in upstream, adding it to the module will necessarily add a "source of truth", and that should have its own key, instead of being shoehorned into existing `settings` or `environment`.
