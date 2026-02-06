From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 22:21:54 +0000
Message-ID: <485453.r3765305183@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#pullrequestreview-3765305183
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a basic example of what's needed to set the generated module's `_file` to get errors to point to the implementation's file.

`lib.setDefaultModuleLocation` is the main part: it basically sets `_file` in the module, which is a special attr the module system uses to know where the module was originally defined.

This isn't perfect though:
- `_file = modulePath` should only apply to the result of `mkConsumerOptions` & `mkProviderOptions`, whereas here it also applies to user code via `inputDefaults`
- the module defined in this file itself, i.e. the return value of `mkConsumer`, is reported being part of `modulePath`, not `lib/contracts/default.nix`. In this case the module is trivial, but over time that might no longer be true and lead to confusion again.
- `mkProvider` needs a similar adjustment

(Using `deferredModule` gives us this for free by propagating `_file` from where the option was set in the original config)
