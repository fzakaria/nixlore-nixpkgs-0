From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarqube-cli: update maintainers
Date: Wed, 25 Nov 2026 14:04:36 +0000
Message-ID: <592618.r6059057178@nixpkgs.nixlore.dev>
In-Reply-To: <592618@nixpkgs.nixlore.dev>
References: <592618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592618#pullrequestreview-6059057178
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR now has multiple problems:
- it drops existing maintainers without any reasoning
- we don't allow to add maintainer handles for a third party

In general i don't think what you're trying to archive is going to work.
I'm not sure if we have documented that anywhere quite this explicitly yet but i think there is a relatively strong consensus around the following points within our community:

- Maintainers should use nixpkgs and the package they help to maintain
- The merge bot is a tool for maintainers but not the only reason to become a maintainer.
- In an ideal scenario maintainers have shown, prior to being added as a maintainer, that they are able to fulfill the role.
- Being a maintainer means familiarizing yourself with nixpkgs and how and why we do things the way we do things.

And then, while we have no strict strict policy against it, but we at least generally don't like it much if the upstream maintainer is the same as the downstream maintainer. Because our maintainers should actually (at least somewhat) review upstream decisions. Otherwise we would give you a direct path to run arbitrary changes on the machines of our users.

In addition all these maintainers are likely to be eligible for loosing their maintainer status within months: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#losing-maintainer-status

Maybe you should consider adding something like a flake to your upstream repo. Then you have direct controll and users can choose to use your package that way if they so wish.
