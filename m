From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: make `get_tty_text` handle CP437 chars correctly
Date: Fri, 28 Aug 2026 13:28:26 +0000
Message-ID: <551804.c5453105650@nixpkgs.nixlore.dev>
In-Reply-To: <551804@nixpkgs.nixlore.dev>
References: <551804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551804#issuecomment-5453105650
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially found this trying to adapt the `ly` tests for this PR: #537820 (test at https://github.com/h7x4/nixpkgs/commit/920c7ecbca03a281e29a0aa149ab09dad2935ca6, ly test: https://github.com/h7x4/nixpkgs/blob/4651bb1e93b161a60975279b6ca8381de59d9a9c/nixos/tests/ly.nix).

With the current implementation, this test will hang here:
```
vm-test-run-emptty> machine: (finished: waiting for login: to appear on tty 1, in 5.24 seconds)
vm-test-run-emptty> machine: making screenshot /nix/store/dqj6w7hfmwagbw9a89h6bhlhc06b71fy-vm-test-run-emptty/emptty.png
vm-test-run-emptty> machine: (finished: making screenshot /nix/store/dqj6w7hfmwagbw9a89h6bhlhc06b71fy-vm-test-run-emptty/emptty.png, in 0.04 seconds)
vm-test-run-emptty> machine: sending keys 'alice\n'
vm-test-run-emptty> machine: (finished: sending keys 'alice\n', in 0.06 seconds)
vm-test-run-emptty> machine: waiting for Password:  to appear on tty 1
```
If you add these line right before this wait, it reveals the issue:
```python
machine.sleep(1)
for row in machine.get_tty_text("1").split("\n"):
    print(repr(row))
```
Output:
```
vm-test-run-emptty> '<<< Welcome to NixOS test (x86_64) - tty1 >>>                                                                                                                   '
vm-test-run-emptty> '                                                                                                                                                                '
vm-test-run-emptty> '�Ŀ�¿�Ŀ�¿�¿� �                                                                                                                                              ô ���'
vm-test-run-emptty> '��� �  � ���                                                                                                                                              ���� �'
vm-test-run-emptty> '�   �  �  �   0.16.1                                                                                                                                            '
vm-test-run-emptty> '                                                                                                                                                          machin'
vm-test-run-emptty> 'e login: alice                                                                                                                                            Passwo'
vm-test-run-emptty> 'rd:                                                                                                                                                             '
vm-test-run-emptty> '                                                                                                                                                                '
```
Visual output:
https://github.com/user-attachments/assets/493934e1-ac82-4a8d-943a-37db4daf299b

Although I'm not completely sure I've understood it correctly, I believe some of the bytes at the start is getting interpreted as a single 2-byte wide utf8 characters despite being meant to take 2 units of length in the output. As a result, the `Password:` string gets shifted across a newline so that the matcher never finds it. Reading from `/dev/vcsu` instead of `/dev/vcs` gives us 32-bit unicode that is harder to misinterpret.
