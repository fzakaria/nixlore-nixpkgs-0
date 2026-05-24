From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review and clean up system.requiredKernelConfig in the systemd module
Date: Sun, 24 May 2026 01:12:32 +0000
Message-ID: <522946.c4527008111@nixpkgs.nixlore.dev>
In-Reply-To: <522946@nixpkgs.nixlore.dev>
References: <522946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522946#issuecomment-4527008111
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, for most kernel nix expressions, `requiredKernelConfig` doesn't actually do anything. See: https://github.com/NixOS/nixpkgs/pull/512636

> All of this is why, in most cases, the implementation of requiredKernelConfig deliberately does absolutely nothing and creates an empty list of assertions, and it's all extremely confusing.

Weirdly enough, the thing that the nixpkgs kernel expressions do that results in this empty list of assertions is setting `passthru.features` to something, so you can work around the assertion by just setting that. If you're not setting a custom kernel then this should already be the case and you should already not trip the `requiredKernelConfig` assertions no matter your config.

I'd say we should update the list of required config anyway, but I'd almost rather just comment them out as TODOs until we actually have a story for it to work correctly. Not sure.
