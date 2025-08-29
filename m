From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Fri, 29 Aug 2025 08:16:15 +0000
Message-ID: <425923.c3236157893@nixpkgs.nixlore.dev>
In-Reply-To: <425923@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#issuecomment-3236157893
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-read the RFC and I think what we're doing here is accepted because we rely on the bootstrap script which is managed upstream. I base my argument on the sentence:

> In https://github.com/NixOS/nixpkgs/pull/164235, @aanderse argued against these kinds of options because they break many assumptions people tend to have on a NixOS system and **recommended using a tooling which would actually try to reconcile the state**, e.g. Terraform (or NixOps I would say).

I interpret this as managing state _in nix_ is frown upon but having a tool that _reconciles state_ is okay. I see the bootstrap script as working in those boundaries.

I agree also we should iron out the kinks but I'd say it's fine the way it is because the default for the new options make them backwards compatible and opt-in. We could add more warnings in the options, maybe add some "before touching this option, make sure you read this section of the manual".
