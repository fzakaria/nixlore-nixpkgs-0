From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 22:28:04 +0000
Message-ID: <541251.r4708355882@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#pullrequestreview-4708355882
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good job so far, this is looking a lot better.

In terms of code review, just a issue with the request headers and very minor comments and formatting problems.

However I ran into the following problem:

I built and tested your changes on my machine, using `nixpkgs-review` and ran into the following error:
```
[nix-shell:~/.cache/nixpkgs-review/pr-541251-2]$ minecraft-server
Minecraft 26.1 and newer requires running the server with Java 25 or above. For information on how to update Java, see https://docs.papermc.io/misc/java-install
```
Different versions of minecraft require specfic `jre` versions, but luckily the papermc api tells us this:
```json
{
  "versions": [
    {
      "version": {
        "id": "26.2",
        "support": {
          "status": "SUPPORTED"
        },
        "java": {
          "version": {
            "minimum": 25
          }
```You will need to store the java version for each papermc derivation in the `versions.json` file, and apply the correct `jre` from it.

See `pkgs/by-name/mi/minecraft-server/versions.nix` to see how they achieve this:
```nix
 getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
```
```nix
jre_headless = getJavaVersion (
          if value.javaVersion == null then
            8
          else if value.javaVersion == 16 then
            17
          else
            value.javaVersion
        ); # versions <= 1.6 will default to 8

```
Please make sure to use `nix run` or `nixpkgs-review` to build and test the binaries locally before requesting another review!

Good luck!
