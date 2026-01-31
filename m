From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFishPlugin: checkInputs not part of checkPhase PATH when sandboxing disabled
Date: Sat, 31 Jan 2026 21:47:45 +0000
Message-ID: <485741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485741
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given a fish plugin with no source files:

```nix
{
  lib,
  buildFishPlugin,
  hello,
  fishtape_3,
  writeScript,
  ...
}:
buildFishPlugin {
  pname = "fish-plugin-checkphase-missing-checkinputs";
  version = "0.0.1";
  src = ./.;

  nativeCheckInputs = [ hello ];
  checkPlugins = [ fishtape_3 ];
  checkPhase = ''
      fishtape ${writeScript "test.fish" ''

        @test "git is not found outside the sandbox" -z (command --search git)

        @test "we can find the hello package" "$(
          command --search hello
        )" = ${lib.getExe hello}

      ''}
  '';
}
```

if built *without* sandboxing, my expectation was that:

* test 1 would fail; `git` would be found (outside the sandbox)
* test 2 would pass; `hello` would be found (since it’s in `nativeCheckInputs`)

the reality is:

* test 1 does fail as expected; `git` is found
* test 2 also fails; `hello` is not found

if built *with* sandboxing, then it works as expected and both tests pass:

* `git` is not found
* `hello` is found

(I didn't find a bug report template that _clearly_ fits this kind of issue, apologies if I should have used a particular one)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485741
