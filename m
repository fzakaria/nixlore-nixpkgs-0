From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Sun, 07 Dec 2025 22:03:53 +0000
Message-ID: <459594.c3623553599@nixpkgs.nixlore.dev>
In-Reply-To: <459594@nixpkgs.nixlore.dev>
References: <459594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459594#issuecomment-3623553599
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw I'm currently prototyping a different mechanism to handle kernel configs which would hopefully make the config available at eval-time (i.e. pushing the task that generate-config.pl is currently doing into some kind of update-script). That way we could exclude the modules in question in the luksroot module if !CONFIG_CRYPTD which would be my preferred solution.

This is an exciting approach! I'd be interested in helping out with this if anything is needed.

---

After some further thinking, I think we can make a couple crypto-specific changes. Most all `additionalKernelModules` are guarded by a sufficiently precise NixOS option, and only the crypto module tries to broadly cover a lot of (crypto) usecases. I've uploaded a [PR](https://github.com/NixOS/nixpkgs/pull/468804) which just fixes up the luksroot module.
