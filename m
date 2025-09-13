From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromadb: deprecate logPath option
Date: Sat, 13 Sep 2025 01:47:16 +0000
Message-ID: <442520.c3287360940@nixpkgs.nixlore.dev>
In-Reply-To: <442520@nixpkgs.nixlore.dev>
References: <442520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442520#issuecomment-3287360940
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell this test was broken by #412528 as running the test right before the PR at the commit 0e9e520ad13e41b04e90db358f0bba0970c42180 has the test pass.

Looking at the OfBorg run for the [PR](https://github.com/NixOS/nixpkgs/runs/43675653732) it actually fails but this was ignored during merge...
```
       > !!!   File "<string>", line 3, in <module>
       > !!!     machine.wait_for_open_port(8000)
       > !!! 
       > !!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
       > cleanup
       > kill machine (pid 11)
       > qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.01 seconds)
       For full logs, run 'nix log /nix/store/3qrf0sx1i0lz6vigp3j25z93i91ahvsg-vm-test-run-chromadb.drv'.
```
Hydra also shows the test passing consistently before the PR was merged https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.chromadb.x86_64-linux/all?page=4
