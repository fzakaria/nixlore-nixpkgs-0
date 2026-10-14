From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Wed, 14 Oct 2026 03:20:49 +0000
Message-ID: <537188.c6160132001@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-6160132001
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Option 5: do no. 2, and make `override` better so that there is no downside.**

We can make `override` pass on extra arguments to the `override` attribute of its result, when one exists.

As an example, if we have package `foo`:
```nix
{ dep1, dep2, withBar ? false }: ...
```
and package `fooBar`:
```nix
{ foo }: foo.override { withBar = true; }
```
we could make it so that `fooBar.override { dep1 = ...; }` *is* legal, and equivalent to `<original foo function> { dep1 = ...; dep2 = pkgs.dep2; withBar = true; }`. We just need to split the arguments to `override` into ‘arguments of this original function’ and ‘everything else’, and apply the former normally, and pay the latter forward. (Any name collisions would favor the outer function — `fooBar` in this example.)

This is a slightly breaking change, but only for consumers that have `callPackage`'d on a function with an ellipsis, since such functions would have their spillover arguments passed on to the inner `override`. Doing that's a bad idea, given how `callPackage` relies on reflection to do its thing, and I'm all for — responsibly, with a warning cycle and good communication — deprecating it. Obviously there are now a few more places in Nixpkgs that do this, following the option 3 approach detailed here. Let's revert them.

POC implementation, not performance tested or microoptimized:
```nix
  makeStackedOverridable =
    f:
    let
      fargs = functionArgs f;
      fargs' = mapAttrs (_: _: true) fargs;
      decorate =
        prevResult:
        if isAttrs prevResult then
          decorateInner prevResult
        else if isFunction prevResult then
          decorateInner (setFunctionArgs prevResult (functionArgs prevResult))
        else
          _: _: prevResult;
      decorateInner =
        prevResult: prevOuterArgs: prevInnerArgs:
        prevResult
        // {
          override = {
            __functor =
              _: newArgs:
              let
                newArgs' = if isFunction newArgs then newArgs (prevInnerArgs // prevOuterArgs) else newArgs;
                newOuterArgs = intersectAttrs fargs newArgs';
                outerArgs = prevOuterArgs // newOuterArgs;
                outerResult = if newOuterArgs == { } then prevResult else f outerArgs;
                innerArgs = prevInnerArgs // removeAttrs newArgs' (attrNames newOuterArgs);
                result =
                  if innerArgs == { } then outerResult
                  else if outerResult ? override then outerResult.override innerArgs
                  else
                    let
                      unexpected = attrNames innerArgs;
                      pos = unsafeGetAttrPos (head unexpected) newArgs;
                      message = [
                        "override called with unexpected argument${if length unexpected > 1 then "s" else ""} '${concatStringsSep "', '" unexpected}'"
                      ] ++ lib.optional (pos != null)
                        "  at ${pos.file}:${toString pos.line}:${toString pos.column}";
                    in
                    throw (lib.concatLines message);
              in
              decorate result outerArgs innerArgs;

            __functionArgs =
              optionalAttrs (prevResult ? override) (functionArgs prevResult.override) // fargs';
          };

          overrideDerivation = arg: decorate (overrideDerivation prevResult arg) prevOuterArgs prevInnerArgs;

          ${if prevResult ? overrideAttrs then "overrideAttrs" else null} = setFunctionArgs (
            arg: decorate (prevResult.overrideAttrs arg) prevOuterArgs prevInnerArgs
          ) (functionArgs prevResult.overrideAttrs);
        };
    in
    optionalAttrs (isAttrs f) f // setFunctionArgs (args: decorate (f args) args { }) fargs;
```
The bulk of the extra work here, relative to the existing `makeOverridable`, is inside the `override` implementation. So although I haven't benchmarked it, I suspect the performance penalty across the entire tree will be mild.
