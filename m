From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildDotnetModule`: `fetch-deps` fails with read-only file system error when using flakes
Date: Tue, 01 Dec 2026 16:22:38 +0000
Message-ID: <596164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596164
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

If you create a flake that has an output package that uses `buildDotnetModule` and `nugetDeps`, then you may want to build and run its `fetch-deps` script in order to generate or update its `nugetDeps` file. Unfortunately, if you try to run its `fetch-deps` script, then you will get a “Read-only file system” error.

## Steps to reproduce

1. Make sure that you have a copy of [this Nix Microsoft .NET Example Git repository](https://codeberg.org/JasonYundt/nix-microsoft-dotnet-example) on your computer.

1. Open a terminal.

1. Change directory into the root of your local copy of the Nix Microsoft .NET Example Git repository by running this command:

    ```bash
    cd <path to nix-microsoft-dotnet-example>
    ```
1. Build that repository’s flake’s default package’s `fetch-deps` script by running this command:

    ```bash
    nix --extra-experimental-features 'nix-command flakes' build .#default.fetch-deps
    ```
1. Try to run the `fetch-deps` script by running this command:

    ```bash
    ./result
    ```
1. Show the previous command’s exit status by running this command:

    ```bash
    printf 'Exit status: %s\n' "$?"
    ```
## Results

When I follow the steps to reproduce on my system, here’s what happens:

<pre><samp>$ cd .
$ nix --extra-experimental-features 'nix-command flakes' build .#default.fetch-deps
$ ./result
fetching dependencies for hello-world
Running phase: unpackPhase
unpacking source archive /nix/store/x185g9n3la80q7s7zdkyllrl5a8a2fnz-hello-world
source root is hello-world
Running phase: patchPhase
Running phase: configureNuget
The template "NuGet Config" was created successfully.

Processing post-creation actions...

Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /tmp/fetch-deps-hello-world.Neb3pd/hello-world/hello-world.csproj (in 40 ms).
  Determining projects to restore...
  Restored /tmp/fetch-deps-hello-world.Neb3pd/hello-world/hello-world.csproj (in 3 ms).
  Determining projects to restore...
  Restored /tmp/fetch-deps-hello-world.Neb3pd/hello-world/hello-world.csproj (in 2 ms).
Finished dotnetConfigureHook
/nix/store/a6jxqhm1jhx0x6hx2yy8dgpf8smx3fai-fetch-deps.sh: line 10: /nix/store/34bvkx3p0s1lfrjm1nxphqy860hi1f6i-source/deps.json: Read-only file system
$ printf 'Exit status: %s\n' "$?"
Exit status: 1
$ </samp></pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596164
