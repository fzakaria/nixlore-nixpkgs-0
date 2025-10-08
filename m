From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 08 Oct 2025 12:42:00 +0000
Message-ID: <449896.c3381333512@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3381333512
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right:

```
beancount_2 = callPackage ../development/python-modules/beancount/2.nix { };
```

I actually dealt with this when locally testing this script. If a python package has hard links to a packages path, evaluation breaks.

This would make us to update paths manually. I thought that best course of action was to not touch the referenced package, in order for this pr to not break anything.
