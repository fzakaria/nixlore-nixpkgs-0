From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ecwolf: update source and meta
Date: Fri, 08 May 2026 12:57:00 +0000
Message-ID: <513217.rc3208780143@nixpkgs.nixlore.dev>
In-Reply-To: <513217.patch.c50ca25fc84b@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev> <513217.patch.c50ca25fc84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217#discussion_r3208780143
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
> @@ -59,51 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            execl(nix_update_path, nix_update_path, '--version', latest_version)
> -          '';
> -    in
> -    [
> -      updateScriptPkg
> -      (lib.getExe nix-update)
> -    ];
> +  passthru.updateScript = nix-update-script { };

I don’t think that replacing the custom `passthru.updateScript` with `nix-update-script` is a good idea.

[At the moment, `pkgs/README.md` says:](https://github.com/NixOS/nixpkgs/blob/f727483c47a45832bf4b112ab0ae058de8696b02/pkgs/README.md#automatic-package-updates)

> ## Automatic package updates
>
> Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.
>
> > [!Note]
> > A common pattern is to use the [`nix-update-script`](https://github.com/NixOS/nixpkgs/blob/f727483c47a45832bf4b112ab0ae058de8696b02/pkgs/by-name/ni/nix-update/nix-update-script.nix) attribute provided in Nixpkgs, which runs [`nix-update`](https://github.com/Mic92/nix-update):
> >
> > \[…\]

Here’s what happens when I run `nix-update --help` using the version of `nix-update` that’s in this pull request’s version of Nixpkgs:

<pre><samp>&lbrack;jayman@Jason-Desktop-Linux:~/Documents/Home/VC/Git/Partially mine/nixpkgs/repo&rbrack;$ git show --stat
commit 45a0d4943d1a296d4475da83644f5d3dacfd8656 (HEAD, pr-keenanweaver/ecwolf-fix)
Author: Keenan Weaver &lt;keenanweaver@protonmail.com&gt;
Date:   Fri Apr 24 17:33:18 2026 -0500

    ecwolf: update source, fix update script and meta

 pkgs/by-name/ec/ecwolf/package.nix | 54 ++++++++----------------------------------------------
 1 file changed, 8 insertions(+), 46 deletions(-)

&lbrack;jayman@Jason-Desktop-Linux:~/Documents/Home/VC/Git/Partially mine/nixpkgs/repo&rbrack;$ nix-shell -p '(import ./. { }).nix-update'

&lbrack;nix-shell:~/Documents/Home/VC/Git/Partially mine/nixpkgs/repo&rbrack;$ nix-update --help
usage: nix-update &lbrack;-h&rbrack; &lbrack;-f FILE&rbrack; &lbrack;-q&rbrack; &lbrack;-F&rbrack; &lbrack;--build&rbrack; &lbrack;--test&rbrack; &lbrack;--review&rbrack; &lbrack;--format&rbrack; &lbrack;--commit&rbrack; &lbrack;-u&rbrack; &lbrack;--update-script-args UPDATE&lowbar;SCRIPT&lowbar;ARGS&rbrack; &lbrack;--url URL&rbrack; &lbrack;--print-commit-message&rbrack; &lbrack;--write-commit-message FILE&rbrack; &lbrack;-vr VERSION&lowbar;REGEX&rbrack; &lbrack;--run&rbrack; &lbrack;--shell&rbrack; &lbrack;--version &lbrack;VERSION&rbrack;&rbrack; &lbrack;--override-filename &lbrack;OVERRIDE&lowbar;FILENAME&rbrack;&rbrack;
                  &lbrack;--system SYSTEM&rbrack; &lbrack;--generate-lockfile&rbrack; &lbrack;--lockfile-metadata-path LOCKFILE&lowbar;METADATA&lowbar;PATH&rbrack; &lbrack;-s SUBPACKAGE&rbrack; &lbrack;--src-only&rbrack; &lbrack;--no-src&rbrack; &lbrack;--use-github-releases&rbrack; &lbrack;--option name value&rbrack;
                  attribute

positional arguments:
  attribute             Attribute name within the file evaluated (defaults to environment variable "UPDATE&lowbar;NIX&lowbar;ATTR&lowbar;PATH")

options:
  -h, --help            show this help message and exit
  -f, --file FILE       File to import rather than default.nix. Examples, ./release.nix
  -q, --quiet           Hide informational messages
  -F, --flake           Update a flake attribute instead
  --build               build the package
  --test                Run package's `passthru.tests`
  --review              Run `nixpkgs-review wip`
  --format              Run `nixfmt`
  --commit              Commit the updated package
  -u, --use-update-script
                        Use passthru.updateScript instead if possible
  --update-script-args UPDATE&lowbar;SCRIPT&lowbar;ARGS
                        Args to pass to `nix-shell maintainers/scripts/update.nix`, subject to splitting.
  --url URL             URL to the repository to check for a release instead of using the URL in the src attribute of the package
  --print-commit-message
                        Print commit message to stdout (implies --quiet)
  --write-commit-message FILE
                        Write commit message to FILE
  -vr, --version-regex VERSION&lowbar;REGEX
                        Regex to extract version with, i.e. 'jq-(.&ast;)'
  --run                 provide a shell based on `nix run` with the package in $PATH
  --shell               provide a shell with the package
  --version &lbrack;VERSION&rbrack;   Version to update to. Possible values are: stable, unstable, fixed, skip, branch
  --override-filename &lbrack;OVERRIDE&lowbar;FILENAME&rbrack;
                        Set filename where nix-update will update version/hash
  --system SYSTEM       The system used to calculate the hash and run other nix commands
  --generate-lockfile   Generate lockfile and replace vendored one
  --lockfile-metadata-path LOCKFILE&lowbar;METADATA&lowbar;PATH
                        Path to the directory containing the metadata (e.g. Cargo.toml) referenced by the lockfile
  -s, --subpackage SUBPACKAGE
                        Attribute of a subpackage that nix-update should try to update hashes for
  --src-only            Only update the source, not dependencies such as npmDeps, cargoDeps or nugetDeps
  --no-src              Do not update the source, only update dependencies such as npmDeps, cargoDeps or nugetDeps
  --use-github-releases
                        Use GitHub releases API instead of ATOM feed to determine the newest version
  --option name value   Nix option to set
</samp></pre>

For the purposes of my argument, the part that talks about `--use-github-releases` is the most important:

<blockquote><pre><samp>  --use-github-releases
                        Use GitHub releases API instead of ATOM feed to determine the newest version
</samp></pre></blockquote>

That quote indicates that there are two methods that `nix-update-script` might use when determining the latest release for a project that’s hosted on GitHub. The first method is using the GitHub Releases API. Unfortunately, the GitHub Releases API does not give correct results for ECWolf. You can verify this using [GitHub CLI](https://cli.github.com):

<pre><samp>&lbrack;jayman@Jason-Desktop-Linux:~&rbrack;$ gh release list --repo ECWolfEngine/ECWolf
no releases found</samp></pre>

I believe that this happens because the ECWolf project creates Git tags for each release but doesn’t turn those tags into [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github).

The second method is using the `releases.atom` feed. Unfortunately, this second method has given incorrect results in the past and may give incorrect results in the future. [This is because pre-releases are included alongside regular releases in `releases.atom` feeds, and there’s no way of distinguishing between a regular release and a pre-release.](https://stackoverflow.com/a/54799378/7593853) (In fact, I’m not even sure if GitHub can distinguish between regular releases and pre-releases for repositories that only use Git tags and don’t create actual GitHub Releases). [Right now, the ECWolf project has a tag that’s named `1.5pre`.](https://github.com/ECWolfEngine/ECWolf/releases/tag/1.5pre) If the ECWolf project was to have a tag named `1.6pre` in the future, then the `releases.atom` feed would report that `1.6pre` is the latest version even though it’s a pre-release. This would cause `nix-update` to update the package to version `1.6pre` which is not what we would want.

I was able to test this by creating [a fork of ECWolf](https://github.com/Jayman2000/ECWolf). The fork is supposed to be a snapshot of what the ECWolf repository looked like right before the `1.4.2` tag was created. I also created [a branch that has all of the changes from this pull request but uses my fork of ECWolf instead of the upstream ECWolf repository](https://codeberg.org/JasonYundt/nixpkgs-backup/src/branch/pr-513217-potential-update-script-problem). In that branch, I also changed the `ecwolf` package to use version 1.4.1 of ECWolf instead of version 1.4.2 of ECWolf. I was able to test the `passthru.updateScript` from this pull request using the branch that I created by doing the following:

1. Open a terminal.

1. Change directory into a local clone of Nixpkgs by running this command:

    ```bash
    cd <path to Nixpkgs>
    ```
1. Fetch the branch that I created by running this command:

    ```bash
    git fetch https://codeberg.org/JasonYundt/nixpkgs-backup.git pr-513217-potential-update-script-problem
    ```
1. Switch to the branch that I created by running this command:

    ```bash
    git switch --detach FETCH_HEAD
    ```
1. Run the `ecwolf` package’s `passthru.updateScript` by running this command:

    ```bash
    nix-shell --argstr package ecwolf maintainers/scripts/update.nix
    ```
1. After the update script has finished, check to see what it did by running this command:

    ```bash
    git diff
    ```
Here’s what happens when I follow those instructions:

<pre><samp>&lbrack;jayman@Jason-Desktop-Linux:~/Documents/Home/VC/Git/Partially mine/nixpkgs/repo&rbrack;$ git diff
diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index de19210a2c22..566fc0ff8a7e 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -18,13 +18,13 @@

 stdenv.mkDerivation (finalAttrs: {
   pname = "ecwolf";
-  version = "1.4.1";
+  version = "1.5pre";

   src = fetchFromGitHub {
     owner = "Jayman2000";
     repo = "ECWolf";
     tag = finalAttrs.version;
-    hash = "sha256-V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
+    hash = "sha256-DedtbG8rmHvqj8O2R9FNYfeFYsTsYNJiWaxcuRZvU0c=";
   };

   patches = &lbrack;
</samp></pre>

The update script updated the `ecwolf` package to `1.5pre`. This is not what we want to have happen.

---

That being said, it would be nice if we could get rid of the custom update script and just use `nix-update-script` instead. If you filed an issue with the ECWolf project, you might be able to convince that project to do the following:

1. Create a GitHub Release for the latest version of ECWolf.

1. Going forward, create GitHub release for all future stable versions of ECWolf (and maybe pre-release versions too).

If the ECWolf project decides to do those two things, then I would approve of removing the `ecwolf` package’s custom update script and replacing it with `nix-update-script`. Otherwise, I think that we should continue to use the custom update script.
