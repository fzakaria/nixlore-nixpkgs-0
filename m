From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Sat, 19 Sep 2026 18:27:01 +0000
Message-ID: <561555.c5744340365@nixpkgs.nixlore.dev>
In-Reply-To: <561555@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#issuecomment-5744340365
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, 0.20 is already out, you could maybe bump this PR ?

I'd like to but simply bumping the hashes isn't enough. At least one test is failing:

```sh
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/henrygd/beszel/agent	1.816s
ok  	github.com/henrygd/beszel/agent/battery	0.007s
--- FAIL: TestIoctlDeviceSizeFailure (0.00s)
    btrfs_linux_test.go:132: 
        	Error Trace:	/build/source/agent/btrfs/btrfs_linux_test.go:132
        	Error:      	An error is expected but got nil.
        	Test:       	TestIoctlDeviceSizeFailure
FAIL
FAIL	github.com/henrygd/beszel/agent/btrfs	0.012s
FAIL

```

unfortunately I don't have the time to dig into this currently. So I suggest to merge this one first and tackle the bump to 0.20.0 in a follow up PR.

However, here are the 0.20.0 hashes if you want to try this yourself:

```nix
  version = "0.20.0";
  src = fetchFromGitHub {
    hash = "sha256-F7N9IVqOk+pNrH1wIqkNthLNhqW+HmTkJB43RwBMWpo=";
  };
  webui = buildNpmPackage {
    npmDepsHash = "sha256-mYAD8FrQwa+F/VgGxFpe8vqucfZaM0PmY+gJJqw1IKk=";
  };
  vendorHash = "sha256-rIDsv9BL4k04dMXm0Sqbdjt+W98SSGEaWYP/laBVFrk=";
```
