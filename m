From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 19:25:42 +0000
Message-ID: <477208.rc2662567330@nixpkgs.nixlore.dev>
In-Reply-To: <477208.r3628046010@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.r3628046010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662567330
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -448,9 +448,17 @@ let
> [...]
> -          (package-stub.overridePythonAttrs (_: {
> -            stdenv = pkgs.clangStdenv;
> -          })).stdenv;
> +          (
> +            (package-stub.override (previousArgs: {
> +              buildPythonPackage = previousArgs.buildPythonPackage.override {
> +                # Turn off deprecation message
> +                handleMsgStdenvArg = message: value: value;

This is a clever hack, and I like that it allows us to keep the test without introducing much complexity.

But to be clear, it's not what I was suggesting in https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2659867912 and it doesn't assert that the warning gets printed.

My initial idea was to introduce an additional testing file that works similar to `lib/tests/test-with-nix.nix`, in this way we can do an "eval within a build", capture the eval's output, and make assertions on it. Just like `lib/tests/modules.sh`.
