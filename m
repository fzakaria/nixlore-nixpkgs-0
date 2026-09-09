From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Wed, 09 Sep 2026 14:59:17 +0000
Message-ID: <561437.c5603994337@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#issuecomment-5603994337
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding the checks to run tests like you added upstream, but the tests failed with a segfault in TestMainGenerateOK. Is this something you ran into/fixed upstream by chance, or is this new?

I used your checkPhase as well to see this failure:

```
  nativeCheckInputs = [
    git
    bash
    zsh
    fish
    shellcheck
    python3Packages.pyflakes
  ];

  checkPhase = ''
    runHook preCheck
    export GOFLAGS=''${GOFLAGS//-trimpath/}
    go test ./...
    runHook postCheck
  '';
```

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/djjn7si15rjx6qyxgjxvs3bvj9jpfvb6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/actionlint
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	actionlint.kjanat.dev	1.364s
?   	actionlint.kjanat.dev/cmd/actionlint	[no test files]
ok  	actionlint.kjanat.dev/cmd/actionlint-action	0.024s
ok  	actionlint.kjanat.dev/fuzz	0.004s
ok  	actionlint.kjanat.dev/scripts/bump-version	0.125s
--- FAIL: TestMainGenerateOK (0.01s)
panic: runtime error: invalid memory address or nil pointer dereference [recovered, repanicked]
[signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x78fd7e]

goroutine 8 [running]:
testing.tRunner.func1.2({0x7ed300, 0xb4f770})
	/nix/store/i77g9dmcd399rmxk8688qfr4g2wzgk37-go-1.26.7/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/i77g9dmcd399rmxk8688qfr4g2wzgk37-go-1.26.7/share/go/src/testing/testing.go:1977 +0x349
panic({0x7ed300?, 0xb4f770?})
	/nix/store/i77g9dmcd399rmxk8688qfr4g2wzgk37-go-1.26.7/share/go/src/runtime/panic.go:860 +0x13a
actionlint%2ekjanat%2edev.(*Project).RootDir(...)
	/build/source/project.go:53
actionlint.kjanat.dev/scripts/check-checks.Actionlint({0x1fea52f8c980, 0x5e, 0x80})
	/build/source/scripts/check-checks/main.go:50 +0x19e
actionlint.kjanat.dev/scripts/check-checks.(*Updater).Update(0x1fea53239c30)
	/build/source/scripts/check-checks/main.go:322 +0xad2
actionlint.kjanat.dev/scripts/check-checks.Update({0x1fea5311d400, 0x109, 0x200})
	/build/source/scripts/check-checks/main.go:353 +0x154
actionlint.kjanat.dev/scripts/check-checks.Main({0x1fea53209560, 0x3, 0x3})
	/build/source/scripts/check-checks/main.go:393 +0x469
actionlint.kjanat.dev/scripts/check-checks.TestMainGenerateOK(0x1fea53174d88)
	/build/source/scripts/check-checks/main_test.go:86 +0x233
testing.tRunner(0x1fea53174d88, 0x879b80)
	/nix/store/i77g9dmcd399rmxk8688qfr4g2wzgk37-go-1.26.7/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/i77g9dmcd399rmxk8688qfr4g2wzgk37-go-1.26.7/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	actionlint.kjanat.dev/scripts/check-checks	0.016s
ok  	actionlint.kjanat.dev/scripts/check-readme	0.009s
ok  	actionlint.kjanat.dev/scripts/generate-action-metadata	0.010s
ok  	actionlint.kjanat.dev/scripts/generate-availability	0.012s
ok  	actionlint.kjanat.dev/scripts/generate-config-schema	0.017s
ok  	actionlint.kjanat.dev/scripts/generate-popular-actions	0.010s
ok  	actionlint.kjanat.dev/scripts/generate-webhook-events	0.006s
FAIL
```
