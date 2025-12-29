From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: fix build process
Date: Mon, 29 Dec 2025 16:09:16 +0000
Message-ID: <474692.c3696926222@nixpkgs.nixlore.dev>
In-Reply-To: <474692@nixpkgs.nixlore.dev>
References: <474692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474692#issuecomment-3696926222
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My PR was failing by some checks in pipelines

Yeah, it was because you were using `builtins.readFile`, which can't be computed at evaluation time. 
It's called an [IFD](https://nix.dev/manual/nix/2.26/language/import-from-derivation) and sadly they are not permitted in nixpkgs yet

It would not make a difference anyway to automatically read the k8sVersion from the go.mod, since you would need to manually edit the hash anyway. So i just removed the IFD and hardcoded it
