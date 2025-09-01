From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Mon, 01 Sep 2025 15:24:07 +0000
Message-ID: <425923.c3242733614@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3242733614
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We essentially should have 2 namespaces for declarative vs imperative users and groups. And in the UI, those users and groups should be not editable.

I mean .. if upstream supported that, it sounds like a pretty elegant solution ...

Successful attempts at state management in nixos tend to involve the capability to nuke and rebuild the managed state at will (at which point it's not state any more :sweat_smile:). So upstream support for managing declarative content (rebuildable and resettable at will) alongside user-editable content (valuable, irreplacable, make backups), should make it easier to get us there.

> Would this work or are there more constraints needed?

As far as state management goes, I think that would be fine. But it's hard to conclusively answer this question. One angle I can think of is interoperability:

What would it take to support LDIF, so that people could have an easier switch from [services.openldap.declarativeContents](https://search.nixos.org/options?channel=unstable&show=services.openldap.declarativeContents&query=openldap)?

How would this PR look, if lldap already had LDIF support?

But these questions all take us away from the question "What's appropriate for NixOS?" to "What's appropriate for an LDAP server?", thus deep into LLDAP architecture. I'm only asking these questions, because adding a DSL for building environment variables for the lldap bootstrap script is already kind of deep - from a NixOS perspective.
