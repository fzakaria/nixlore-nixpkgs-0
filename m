From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Mon, 08 Sep 2025 09:46:31 +0000
Message-ID: <425923.c3265472050@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3265472050
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas What do you think of the following behavior. It's not perfect but I think it's the best backwards compatible solution to still expose the bootstrap script while not allowing the user to inadvertently shoot themselves in the foot.

1. Move everything under `services.lldap.declarative`.
1. Have a `declarative.users.enable` and `declarative.groups.enable` boolean options defaulting to `false`.
1. Have a `declarative.users.mutable` and `declarative.groups.mutable` boolean options defaulting to `false`.
1. Move the `ensure*` options under respectively `declarative.users.users`, `declarative.groups.groups`, `declarative.users.extraFields` and `declarative.groups.extraGroups`.

The behavior would be the same and independent for `users` and `groups`. Let's take `groups` as example:

If `declarative.groups.enable` is `false` (the default), the evaluation fails if any of `declarative.groups.mutable`, `declarative.groups.groups` or `declarative.groups.extraFields` are not set to their respective default values. The error explains that setting those options can lead to lost data and if the user is sure they want that, they can set the `.enable` option to `true`.

If `declarative.groups.enable` is `true`, then we let them use the `declarative.groups.*` options.

The `declarative.groups.mutable` is the option used if they want both imperative and declarative groups to co-exist. It's the option choosing if groups not managed declaratively should be deleted or not.
