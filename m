From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Tue, 03 Feb 2026 12:49:02 +0000
Message-ID: <475732.c3841121849@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3841121849
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't dug into it much, but `python-openstackclient` seems to be the actual failure with all the others depending on it: https://hydra.nixos.org/build/320764559

Yes, openstack packages are still being updated in order to support Python 3.14.  
This is particularity true for `python-openstackclient` (other clients depends of this package)

There are no official support for Python > 3.13. It is a work in progress.
This is why the OpenStack team has allowed openstackclient's tests to fail on master with Python 3.14

We might at some point disable some tests of the client in order to make the build pass. [Upstream](https://review.opendev.org/c/openstack/openstack-zuul-jobs/+/968510) expect official support in [October 2025](https://governance.openstack.org/tc/reference/runtimes/2026.1.html#python).
