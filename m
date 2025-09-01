From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Mon, 01 Sep 2025 16:59:56 +0000
Message-ID: <425923.c3242933182@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3242933182
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas After reading the documentation for openldap’s declarative option, I can’t say it’s very smart:

> All data will be erased when starting the LDAP server. Modifications to the database are not prevented, they are just dropped on the next reboot of the server

This seems dangerous too. Replicating this in LLDAP with also the mutableConfig options is easy enough though. Should we do that instead? So essentially either have mutableConfig=true and we disallow anything in declarative or the opposite?

in other words we make the distinction between imperative and declarative pretty clear.
