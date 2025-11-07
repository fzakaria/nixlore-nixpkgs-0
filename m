From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.gtk4-desktop-icons-ng-ding: cannot run apps without execute bit on .desktop
Date: Fri, 07 Nov 2025 00:15:43 +0000
Message-ID: <459293.c3499927472@nixpkgs.nixlore.dev>
In-Reply-To: <459293@nixpkgs.nixlore.dev>
References: <459293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459293#issuecomment-3499927472
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming there are no practical solutions, here's an idea for you:

1. Copy the `.desktop` file to `~/Desktop` (do not symlink)
2. Set the execute bit on this copy

In order to avoid these copies de-synchronising between updates to the package, you should add some sort of "activation" program in your NixOS config that correctly performs the above operations automatically. This should make the functionality relatively transparent in long-term usage.
