From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Wed, 17 Sep 2025 11:39:52 +0000
Message-ID: <437972.c3302593283@nixpkgs.nixlore.dev>
In-Reply-To: <437972@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#issuecomment-3302593283
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  but I really think this use case is better handled by

`lib.types.record` is useful, but it serves a **different purpose**:
1. With `lib.types.submoduleWith`, the initial module of the custom module system is specified, allowing `config`, `imports`, and other module attributes to be defined, not just `options`. Access to `config._module.args` is already valuable.
2. `lib.types.record` definitions do not appear to support arguments. Even a `name` alone may not be sufficient. If argument support is out of scope, that only proves that `lib.types.record` and `lib.types.submoduleWith { onlyDefinesConfig = true; }` serve different purposes.

Both approaches are valid for different use cases. `shorthandOnlyDefinesConfig` exists to allow using a option named `config` without writing `config.config = ...`. The motivation for introducing `onlyDefinesConfig` was the inability to pass module arguments to submodules when using `shorthandOnlyDefinesConfig = true;`, while still keeping the "onlyDefinesConfig" behavior.
