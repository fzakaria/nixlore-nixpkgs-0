From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add versionCheckScript parameter
Date: Thu, 21 Aug 2025 14:06:17 +0000
Message-ID: <434354.c3210760555@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354#issuecomment-3210760555
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The problem here is that these arguments could not contain any spaces. For example `versionCheckProgramArgsArray = [ "--version" "--foo=some arg with spaces" ]` couldn't be distinguished from `versionCheckProgramArgsArray = [ "--version" "--foo=some" "arg" "with" "spaces" ]`
> 
> Are you sure it is impossible? If you could prove it for me, it'd be great.

Iiuc all attributes in a `mkDerivation` call are passed as environment variables to the builder and setup hooks, after converting their values to strings using `toString`. For a list `toString` returns the elements separated by spaces, so for example `toString [ "foo" "bar baz" ] == "foo bar baz" == toString [ "foo" "bar" "baz" ]` (i.e. from just the string representation we can't tell whether bar and baz are two separate elements or one element which contains a space). In a `__structuredAttrs = true;` derivation this wouldn't be a problem though.

> > (see [wgpu-py](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/development/python-modules/wgpu-py/default.nix#L137) for a concrete example).
> 
> That's an extreme example! When I created `versionCheckHook`, I never expected it to be used for such complex cases :). If you ask me, that example should be even more common, and it should be transformed to a generic `pythonVersionCheckHook`, that can be used in many Python packages!

Yeah I agree, in this specific case a dedicated `pythonVersionCheckHook` would probably be a better fit.

> > if you need to chain multiple commands to extract the version like in [menulibre](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/me/menulibre/package.nix#L53)
> 
> `versionCheckHook` doesn't need to see the version clearly separated from other text.

That's true, however some programs include a lot more information in the `--version` output than just the version and maybe the program name. I think in these cases it can make sense to extract the version first, so in case the version does *not* match, the `versionCheckHook` doesn't accidentally find the expected version in a different part of the output and thus succeeds.

> To summarize, you have given a fair amount of edge cases where seemingly `versionCheckHook` doesn't fit. I wish to keep it simple as it is now. The only actually valid example that demonstrates a (currently mysterious) limit of `versionCheckHook` is that of `mini-calc`, and I think it should be investigated, because we might learn something profound for Nixpkgs in general out of it.
> 
> Although I don't think it should be needed for any program in the world, I believe that in principal our Nix - Bash interface should support arguments with spaces, and that should solve even the `python -c 'import .. print(..__version__)'` usecase, which I think should be generalized to a separate `pythonVersionCheckHook` either way.

I agree that most examples I mentioned here are edge cases and that the `versionCheckHook` as is already works very well for many "normal" packages. However I really would like to have a good solution for those cases that `versionCheckHook` doesn't support right now. Currently you either have to use `testers.testVersion` (which in my opinion is suboptimal because you can't integrate it into your main derivation, so you always have to remember to also build `my-pkg.tests.version` separately), or you write a custom `installCheckPhase`.

Personally, I don't think this PR would add too much complexity to `versionCheckHook` and it would resolve many different limitations of the current implementation, so in my opinion a generic solution like this which can resolve all of these limitations and make `versionCheckHook` as useful as `testers.testVersion` would make sense. Of course I do understand that you would like to keep the implementation as simple as possible, I just don't think that this PR would make it much more complex than it already is.
