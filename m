From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.modules: Add hint when using `config` in `imports`
Date: Sat, 02 Aug 2025 09:15:47 +0000
Message-ID: <430204.c3146383987@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204#issuecomment-3146383987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right.
My primop idea would allow the message to be a single, coherent one, but after generalizing your solution, I find that plain `addErrorContext` produces a remarkably good result:

Here's an import from `_module.args.custom`:

```

       … while evaluating the module argument `custom' in "/home/user/src/nixpkgs-master/lib/tests/modules/import-custom-arg.nix":

       … noting that argument `custom` is not externally provided, and querying `_module.args` instead, requiring `config`

       … if you get an infinite recursion here, you probably reference `config` in `imports`. This is not possible. If you are trying to achieve a conditional behavior dependent on `config`, consider importing unconditionally, and using `mkEnableOption` and `mkIf` to control its effect.

       error: infinite recursion encountered
```

The test helps to ensure that we don't provide this context where it's not relevant or accurate.
I've also made a few attempts to get it to trigger incorrectly but failed.
I'd gladly release this change and correct it if needed.

I believe we could further generalize this to `options`, but that could be a follow-up, and it doesn't have nearly the same impact.

Do my changes look ok to you?
