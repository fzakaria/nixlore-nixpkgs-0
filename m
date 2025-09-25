From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Thu, 25 Sep 2025 20:34:18 +0000
Message-ID: <444597.c3335856047@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3335856047
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look a bit more closely, you'll see that those hardening option are actually softening options 😅 and on top of that they are for whisper, not piper. Thanks to your fix (commit setting `HF_HOME` a while ago) I'm now able to remove these.

I did get some time to debug this though and made progress.

Here is the 'softening' override that allows my service to get past the `/proc/cpuinfo`/`OnnxRuntimeException` error and produce a `wyoming-piper: error: unrecognized arguments: --piper /nix/store/qy8dmcp798xjivcfkc4mg8x12i886gmq-piper-tts-1.3.0/bin/piper` error, which is now expected [given my comment on your PR](https://github.com/NixOS/nixpkgs/pull/445344#discussion_r2380225900).

```nix
    systemd.services."wyoming-piper-myPiperServer".serviceConfig = {
      ProcSubset = mkForce "all";
    };
```

I can open a PR with this `ProcSubset` fix, as well as remove the `--piper` option if you think this is the core of the issue.
