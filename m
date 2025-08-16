From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix tests in Darwin sandbox
Date: Sat, 16 Aug 2025 02:08:49 +0000
Message-ID: <431202.c3193168883@nixpkgs.nixlore.dev>
In-Reply-To: <431202@nixpkgs.nixlore.dev>
References: <431202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431202#issuecomment-3193168883
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I would rather do less `fakeroot` than more. It’s pretty cursed. I’d like to get to the point where `sandbox = true` can build things reliably enough to be on by default, through improvements in both the default sandbox profile and in Nixpkgs, since sandbox profiles in derivations are a huge hole in the security model. https://github.com/NixOS/nix/pull/10878 seems like a mistake to me, as it is yet another side channel for derivation builds to communicate with each other and the outside world:
```nix
{
  runCommandCC,
  role,
}:
    
let
  src = ''
    #include <stdlib.h>
    #include <string.h>
    #include <stdio.h>
    #include <sys/ipc.h>
    #include <sys/msg.h>

    struct message {
        long type;
        char text[64];
    };

    int main(int argc, char **argv)
    {
        int queue = msgget(1234, IPC_CREAT | 0666);
        if (strcmp(argv[1], "server") == 0) {
            if (msgsnd(queue, &(struct message){
                .type = 1,
                .text = "hi",
            }, sizeof("hi"), 0) < 0) abort();
        } else {
            struct message m;
            if (msgrcv(queue, &m, 64, 1, 0) < 0) abort();
            puts(m.text);
        }
    }
  '';
in

runCommandCC "sysv-ipc-test" {
  sandboxProfile = "(allow ipc-sysv*)";
} ''
  cc ${builtins.toFile "test.c" src}
  ./a.out ${role}
''
```
It looks like `fakeroot` can be used with loopback TCP, which should work in combination with `__darwinAllowLocalNetworking`, but it would really be ideal if it could use Unix sockets instead… but I’d still lean towards less test coverage over `fakeroot` in many cases, since you’re not exactly testing against the real operating system API.
