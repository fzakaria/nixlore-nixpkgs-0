From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/modules: moduleArgs are magic
Date: Thu, 25 Sep 2025 18:09:02 +0000
Message-ID: <446068.c3335305966@nixpkgs.nixlore.dev>
In-Reply-To: <446068@nixpkgs.nixlore.dev>
References: <446068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446068#issuecomment-3335305966
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to do with how Nix resolves information for `builtins.functionArgs`. A basic lambda would have no named attributes and thus would return `{}`. This prevents the module system from knowing what attributes are needed, and thus they can't be passed to the module.

The function which controls this behaviour is [applyModuleArgs](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L663-L695), and I suppose it could probably explicitly mention how the `functionArgs f` call affects what attributes are given to a module, to avoid this sort of confusion.

> I think this causes confusion because its unexpected magic

The module system _is_ magic 😄.
