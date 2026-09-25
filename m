From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails to display `systemd.services` when sub-options have no defined value
Date: Fri, 25 Sep 2026 22:59:27 +0000
Message-ID: <453165.c5840806824@nixpkgs.nixlore.dev>
In-Reply-To: <453165@nixpkgs.nixlore.dev>
References: <453165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453165#issuecomment-5840806824
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on the nixos-option side we could change the printing of the value to use `safeToPretty` (which is probably a good idea, same reason why we use it when printing option values with the recursive flag)...

It'd still end up showing "Value: «error»", but would at least still show the other information that one might be interested in (like description, declaration/definition locations). Doing better than that on the nixos-option side would probably require writing a "more careful" custom prettyprinter
