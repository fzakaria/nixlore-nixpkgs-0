From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_linux-rt=5Flatest_6.6.112_=E2=86=92_6.18.1?=
Date: Wed, 17 Dec 2025 21:07:20 +0000
Message-ID: <470782.c3667164225@nixpkgs.nixlore.dev>
In-Reply-To: <470782@nixpkgs.nixlore.dev>
References: <470782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470782#issuecomment-3667164225
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RT kernel patches are still being published for current versions, so I think the problem here is just that the update script is broken

The way I read the update script, it only updates existing versions though:

```bash
main() {
    if [ $# -ge 1 ]; then
        update-if-needed "$1"
    else
        update-all-if-needed
    fi
}

update-all-if-needed() {
    for f in "$(dirname "$0")"/linux-rt-*.nix; do
        update-if-needed "$f"
    done
}
```

I also thought that these patches landed in upstream as well.

So building linux_rt is only a matter of `boot.kernelPatches = [{ structuredExtraConfig.PREEMPT_RT = lib.kernel.yes; }];`, no?
