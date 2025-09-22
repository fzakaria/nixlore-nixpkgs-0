From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Mon, 22 Sep 2025 19:40:04 +0000
Message-ID: <444597.c3321124527@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3321124527
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `useCUDA = true`, so I've bypassed this issue with config not evaluating, but I'm getting `wyoming-piper: error: unrecognized arguments: --use-cuda` error when starting the service?

Here is the whole `ExecStart`:

```
ExecStart="/nix/store/g92gj2f62hd000bf2ya6ykrmyc2wdiyi-wyoming-piper-1.6.3/bin/wyoming-piper" "--data-dir" "/var/lib/wyoming/piper" "--uri" "tcp://0.0.0.0:10200" "--piper" "/nix/store/xqrbccsakxcsnqxvcs91licwl7v6li49-piper-tts-1.3.0/bin/piper" "--voice" "en_US-ryan-high" "--speaker" "0" "--length-scale" "1.000000" "--noise-scale" "0.667000" "--noise-w" "0.333000" "--streaming" "--use-cuda"
```

Do you think this might be related in some way or is it its own issue?

I'm tracking `nixos-unstable` and this is happening with revision `8eaee110344796db060382e15d3af0a9fc396e0e`, previously the service was working fine, but it broke after updating it.
