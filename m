From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Tue, 07 Oct 2025 09:05:32 +0000
Message-ID: <449123.c3375900441@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3375900441
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Beyond establishing builtins prefix conventions, this proposal should decide whether to add more attributes to the prelude or discourage existing ones.

This is certainly out of scope for Nixpkgs. This needs to be done in Nix - and also Lix. Before any of that could be relevant for Nixpkgs, that would take a few years, because we keep compatibility here.

The most consistent and least controversial thing we can do is to enforce removal of the `builtins` prefix for all builtins that are available globally in both Nix and Lix since 2.18. That's what the nixd rule does, IIUC. With that implementation in mind, it makes no sense to discuss or commit a written rule that is different to that and would be superseded in a matter of days or weeks.

We could also force the addition of the `builtins` prefix for all others, but I'm not sure whether there are any relevant cases at all.
