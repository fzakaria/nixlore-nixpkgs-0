From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: fix aapt errors in flake environments
Date: Mon, 17 Aug 2026 15:36:09 +0000
Message-ID: <528976.c5317368867@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976#issuecomment-5317368867
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Henry-Hiles Sorry, but I don't want to cause unnecessary CI reruns. 

Instead, I would recommend that you either clone my Nixpkgs fork (always found hyperlinked in the header of any given PR), or that you temporarily add it as a remote to your existing Nixpkgs repository. Then you can pull the branch you're interested in, and make any changes you want.

So in this case:

```sh
# Get a local copy of the PR's branch

cd /path/to/local/nixpkgs/repo
git remote add username-generic git@github.com:username-generic/nixpkgs.git
git pull username-generic fix-flutter-aapt
git switch fix-flutter-aapt

# Test in a regular shell

nix shell /path/to/local/nixpkgs/repo#flutter

# Test against a Flake

nix develop --override-input nixpkgs /path/to/local/nixpkgs/repo --flake /path/to/flake
```

I'm not always quick to respond, so this may also save you time in similar future cases.

Also, good luck with Nexus. I've heard good things about it recently.
