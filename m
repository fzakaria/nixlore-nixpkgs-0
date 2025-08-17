From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add versionCheckScript parameter
Date: Sun, 17 Aug 2025 10:17:16 +0000
Message-ID: <434354.c3194288040@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354#issuecomment-3194288040
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the quick feedback!

> It should target `staging`.

Yes, but I think it already does?

> ### Easier to digest diff
> In such cases where the changes include a new conditional branch, it'd be easier to review this if the `versionCheckHook/hook.sh` changes would be split to 2 commits, where the diff of the 1st of which is something like this: [...]
> The next commit can be a pure bash formatting commit.

On GitHub you can enable the "Hide whitespace" option (hidden behind the small gear icon) to make the diff more readable. Also tools like difftastic exist, but those of course require the PR to be checked out locally. I personally don't really see much value in splitting the commit this way, but if it helps reviewing this PR I will do that of course.

> ### A different API suggestion
> Do you think it'd be possible to support a simpler API for multiple arguments? I was thinking of supporting `versionCheckProgramArgsArray` which will take precedence over `versionCheckProgramArg`.

The problem here is that these arguments could not contain any spaces. For example `versionCheckProgramArgsArray = [ "--version" "--foo=some arg with spaces" ]` couldn't be distinguished from `versionCheckProgramArgsArray = [ "--version" "--foo=some" "arg" "with" "spaces" ]` (see [wgpu-py](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/development/python-modules/wgpu-py/default.nix#L137) for a concrete example). This wouldn't be a problem with `versionCheckScript`. However I do agree that your suggestion would make it simpler for consumers as they wouldn't have to use the `placeholder "out"` trick to get the program path. But maybe we could simply forward the `versionCheckProgram` variable (which already defaults to the `mainProgram` path) to the bash script, so you would write something like `versionCheckScript = "$versionCheckProgram version --foo --bar";`?

Besides supporting more than one argument, another advantage of `versionCheckScript` is that it would allow for more complex commands, for example if you need to write something to stdin like in [mini-calc](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/mi/mini-calc/package.nix#L32) or if you need to chain multiple commands to extract the version like in [menulibre](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/me/menulibre/package.nix#L53) or [lib25519](https://github.com/NixOS/nixpkgs/blob/a111590ebdb2527f2b74ce7df0019cf7ef9792ec/pkgs/by-name/li/lib25519/package.nix#L64).

> I don't like how Bash is pulled there - it is too complex IMO for something which is already almost supported. BTW this would make the diff easier to digest, as you'd simply set differently the `command` Bash array.

Hm, doesn't `mkDerivation` itself already pull in bash? Is there any other application for setup hooks than to use them in other derivations? Maybe we could use `stdenvNoCC.shell` instead? It looks like this would also use `bashNonInteractive` instead of `bashInteractive` (which `bash` is an alias of).
