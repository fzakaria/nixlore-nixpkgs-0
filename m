From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Fri, 24 Apr 2026 17:05:36 +0000
Message-ID: <509697.c4314938926@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4314938926
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I'm second guessing the `nix run` usability here - I've been working on the rc script generator, and to make its output runnable with `nix run` requires devShell.nix having access to `bashInteractive` for the new shebang line, which adds an explicit post-bootstrap dependency to these scripts. It would be nice if these scripts could be reused for the bootstrap derivations, and if you're trying to debug a broken bootstrap derivation in a devshell you aren't going to have access to `bashInteractive` from your nixpkgs checkout. Even if the bootstrap derivations end up with completely custom devshells these would break the `nix run` pattern so `nix develop` couldn't depend on being able to do that.

It seems like we need to continue providing the shell from the `nix develop` implementation. What do you think?
