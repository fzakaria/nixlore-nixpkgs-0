From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: babashka: fails to find clojure tools when running jar
Date: Wed, 06 Aug 2025 00:53:25 +0000
Message-ID: <431312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431312
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05 and unstable

### Describe the bug

If babashka tries to run a jar that contains a different version of clojure tools then it was built with, it throws an error "Clojure tools not yet in expected location". Manually setting DEPS_CLJ_TOOLS_VERSION to the version babashka was built with fixes this.

Originally reported by Stoating [in the Clojurians Slack](https://clojurians.slack.com/archives/C02S1GEKU4C/p1753813883469169).

### Steps to reproduce

flake.nix:
```nix
{
  description = "bb-tools-version-repro";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/e2000273f2bb4ea10724aad6f2c1d27f0a1669a2";
    flake-utils.url = "github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }@inputs:
    flake-utils.lib.eachDefaultSystem (
      system:
      with import nixpkgs {
        inherit system;
      };
      let
        depsCljJar = fetchurl {
          url = "https://github.com/borkdude/deps.clj/releases/download/v1.12.1.1543/deps.clj-1.12.1.1543-standalone.jar";
          sha256 = "sha256-AQBv03xE3RbW6GDKcMsjNxKfEak2bEjJHcY+kJx8fqA=";
        };
        run-deps-clj = pkgs.writeShellApplication {
          name = "run-deps-clj";
          text = ''
            ${babashka}/bin/bb -e '(babashka.tasks/shell "java -jar ${depsCljJar} -e 0")'
          '';
        };
        run-deps-clj-fixed = pkgs.writeShellApplication {
          name = "run-deps-clj-fixed";
          text = ''
            DEPS_CLJ_TOOLS_VERSION=${babashka.clojure-tools.version} ${run-deps-clj}/bin/run-deps-clj
          '';
        };
      in
      {
        packages = {
          inherit run-deps-clj run-deps-clj-fixed;
        };
      }
    );
}
```
`nix run .#run-deps-clj` fails
`nix run .#run-deps-clj-fixed` succeeds

### Expected behaviour

babashka runs successfully

### Screenshots

_No response_

### Relevant log output
```console
Clojure tools not yet in expected location: /nix/store/ihra0fprcjr4s4h6z597wgqjfkxncrl4-babashka-1.12.206/clojure_tools/clojure-tools-1.12.1.1543.jar
Exception in thread "main" java.io.FileNotFoundException: /nix/store/ihra0fprcjr4s4h6z597wgqjfkxncrl4-babashka-1.12.206/clojure_tools/TRANSACTION_START (Permission denied)
        at java.base/java.io.FileOutputStream.open0(Native Method)
        at java.base/java.io.FileOutputStream.open(FileOutputStream.java:289)
        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:230)
        at clojure.java.io$fn__11522.invokeStatic(io.clj:230)
        at clojure.java.io$fn__11522.invoke(io.clj:230)
        at clojure.java.io$fn__11459$G__11428__11466.invoke(io.clj:69)
        at clojure.java.io$fn__11496.invokeStatic(io.clj:166)
        at clojure.java.io$fn__11496.invoke(io.clj:166)
        at clojure.java.io$fn__11472$G__11424__11479.invoke(io.clj:69)
        at clojure.java.io$writer.invokeStatic(io.clj:119)
        at clojure.java.io$writer.doInvoke(io.clj:104)
        at clojure.lang.RestFn.invoke(RestFn.java:410)
        at clojure.lang.AFn.applyToHelper(AFn.java:154)
        at clojure.lang.RestFn.applyTo(RestFn.java:132)
        at clojure.core$apply.invokeStatic(core.clj:669)
        at clojure.core$spit.invokeStatic(core.clj:6956)
        at clojure.core$spit.doInvoke(core.clj:6956)
        at clojure.lang.RestFn.invoke(RestFn.java:425)
        at borkdude.deps$clojure_tools_install_BANG_.invokeStatic(deps.clj:572)
        at borkdude.deps$_main$fn__235.invoke(deps.clj:953)
        at borkdude.deps$_main.invokeStatic(deps.clj:953)
        at borkdude.deps$_main.doInvoke(deps.clj:911)
        at clojure.lang.RestFn.applyTo(RestFn.java:137)
        at borkdude.deps.main(Unknown Source)
Error while executing task:
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-76061203-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.6.1) 2.29.0`
 - nixpkgs: `/nix/store/mdxsszw2yk4zywqvsf81m1vidnzxgskk-nixpkgs-25.05/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431312
