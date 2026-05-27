From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: add style guide rule for Mad Lib code
Date: Wed, 27 May 2026 17:57:47 +0000
Message-ID: <493398.c4557185663@nixpkgs.nixlore.dev>
In-Reply-To: <493398@nixpkgs.nixlore.dev>
References: <493398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493398#issuecomment-4557185663
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s pretty pervasively assumed that you can write things like `${somepkg}/lib/foo`, as Nix store object paths can’t contain spaces.

That’s part of the reason why it’s so important to include guidelines like this one. People often assume that Nix store object paths don’t need to be escaped because they can’t contain spaces, but there are two different problems with that assumption. The first problem is that Nix store object paths actually can contain spaces. [Any byte other than the null byte can appear in a Nix store object path if you use a custom Nix store location (something other than `/nix/store`).](https://codeberg.org/JasonYundt/nix-alternate-store-example) The second problem is the fact that there are characters other than space that may need to be escaped. For example, if the path to your Nix store contains backslashes, then those backslashes need to be escaped. Including backslashes in the path to your Nix store may not be realistic at the moment, but might become very common in the future [if Nix gets ported to Windows and the default path for the Nix store on Windows ends up being `C:\nix\store`](https://github.com/NixOS/nix/issues/9389).

---

> I tend to write Bash build snippets in Nix code more defensively than most, but applying this across the board would make a huge part of the tree violate the guidelines, and the churn to address it would be non‐automatable and produce quite noisy code.

I agree that a lot of the code in Nixpkgs violates this rule. I think that’s part of the reason why we need to have a rule like this one: people often don’t use functions like `lib.strings.escapeShellArg` because they don’t know that those functions exist or that they should be used.

---

> There’s also an interaction with structured attributes here; `configureFlags = [ "--with-foo=${lib.escapeShellArg foo}" ];` may be more correct without structured attributes (though spaces will still trip it up), but with structured attributes it becomes wrong and `${foo}` would be correct.

At the moment, this pull request adds the following text:

>  Don’t use safe guards if doing so would break something:
>
>  ```nix
>  { writeShellScript }:
>  let
>    bashStrictMode = "set -o errexit -o nounset -o pipefail";
>  in
>  writeShellScript "strict-hello-world" ''
>    ${bashStrictMode}
>
>    echo 'Hello, world!'
>  ''
>  ```
>
>  instead of
>
>  ```nix
>  { lib, writeShellScript }:
>  let
>    bashStrictMode = "set -o errexit -o nounset -o pipefail";
>  in
>  writeShellScript "strict-hello-world" ''
>    ${lib.strings.escapeShellArg bashStrictMode}
>
>    echo 'Hello, world!'
>  ''
>  ```

I feel like situations like the one that you just mentioned are already covered by that exception to the rule. Would it better if this pull request was updated to explicitly mention something about structured attributes?

---

> Otherwise I think this goes against idiomatic practice and would require weakening of
> 
> > Safe guards should be included even if you believe that a value will never contain anything that needs to be escaped (you might be mistaken, and the situation might change with future code changes).
> 
> to exempt at least store objects.

Here’s my concern with that idea: it would require more judgement. When I wrote the rule, I was concerned about people having to judge whether or not it’s appropriate to use one of these functions. It’s really hard to correctly judge whether or not it’s strictly necessary to employ one of these safe guards, and it’s easy to accidentally think “oh, I don’t need a safe guard here” even though you really do need a safe guard there.

If we add an additional exception for Nix store object paths, then people would have to think about whether or not the string that they are embedding is guaranteed to contain a Nix store object path. The more determinations that someone has to make, the more likely they are to make a mistake.
