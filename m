From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Sat, 21 Feb 2026 18:01:15 +0000
Message-ID: <492771.c3939176206@nixpkgs.nixlore.dev>
In-Reply-To: <492771@nixpkgs.nixlore.dev>
References: <492771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492771#issuecomment-3939176206
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in `passthru.tests` did not pass.

Indeed:

```
created 6 symlinks in user environment
error: pkg: could not read URL and no cached package index available, please verify internet connection
error: called from
    get_validated_pkg_list at line 169 column 7
    pkg at line 597 column 9
error: ignoring const execution_exception& while preparing to exit
```

@KarlJoad what do you think about this? Here's a relevant quote from the release notes:

> - The `pkg` command has these user-visible changes:
>   * The package installation command `pkg install foo` now automatically determines whether `foo` is a local file, a URL, or an unqualified package name in that order, and installs it as appropriate.  The `-forge` option is no longer required.
>   * There is a new search command for packages: `pkg search foo bar baz` searches the Octave Packages index for packages having all the listed keywords in their description.  Search terms can also be specified as regular expressions.
>   * The old command `pkg list -forge`, which returned a list of packages found online, has been replaced by `pkg search -refresh -all`.
>   * Package metadata is now cached locally on the computer as a backup for reliability.  It is updated automatically when an operation that needs the current package index such as `install`, `update`, or `search` is run the first time in an Octave session.  Metadata updates can also be done on demand with the new option `-refresh` for those three actions.
>   * Package tarballs are now verified using SHA256 if they are downloaded during `pkg install` or `pkg update`.

And the full file is available here:

https://github.com/gnu-octave/octave/blob/default/etc/NEWS.11.md
