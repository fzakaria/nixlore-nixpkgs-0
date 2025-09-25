From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Thu, 25 Sep 2025 21:05:22 +0000
Message-ID: <444597.c3335942653@nixpkgs.nixlore.dev>
In-Reply-To: <444597@nixpkgs.nixlore.dev>
References: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597#issuecomment-3335942653
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-run --user -p ProcSubset=pid --wait cat /proc/cpuinfo` does indeed work for me as well, but `sudo systemd-run -p ProcSubset=pid --wait cat /proc/cpuinfo` fails.

Also tried running wyoming-piper directly:

```
❯ sudo systemd-run -p ProcSubset=pid --wait /nix/store/hc42z6an90z5fc7c2wv0avh5nvkswd7i-wyoming-piper-2.0.0/bin/wyoming-piper --data-dir /tmp/wyoming-test --voice en_US-ryan-high --uri tcp://127.0.0.1:10203
Running as unit: run-p872522-i872822.service; invocation ID: 9ea05efaf24541dfbcab00b37860ed81
Finished with result: core-dump
Main processes terminated with: code=dumped, status=6/ABRT
Service runtime: 823ms
CPU time consumed: 320ms
Memory peak: 25M (swap: 0B)

❯ sudo journalctl -eu run-p872522-i872822.service | head
Sep 25 23:01:57 brutus systemd[1]: Started [systemd-run] /nix/store/hc42z6an90z5fc7c2wv0avh5nvkswd7i-wyoming-piper-2.0.0/bin/wyoming-piper --data-dir /tmp/wyoming-test --voice en_US-ryan-high --uri tcp://127.0.0.1:10203.
Sep 25 23:01:57 brutus wyoming-piper[872523]: Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
Sep 25 23:01:57 brutus wyoming-piper[872523]: terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
Sep 25 23:01:57 brutus wyoming-piper[872523]:   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
Sep 25 23:01:58 brutus systemd-coredump[872525]: Process 872523 (.wyoming-piper-) of user 0 dumped core.

❯ systemd-run --user -p ProcSubset=pid --wait /nix/store/hc42z6an90z5fc7c2wv0avh5nvkswd7i-wyoming-piper-2.0.0/bin/wyoming-piper --data-dir /tmp/wyoming-test --voice en_US-ryan-high --uri tcp://127.0.0.1:10204
Running as unit: run-p873458-i873758.service; invocation ID: 4b36fe7147024cb7a8605fbb7d74042b
^C

❯ journalctl --user -eu run-p873458-i873758.service | tail
Sep 25 23:03:50 brutus systemd[234795]: Started [systemd-run] /nix/store/hc42z6an90z5fc7c2wv0avh5nvkswd7i-wyoming-piper-2.0.0/bin/wyoming-piper --data-dir /tmp/wyoming-test --voice en_US-ryan-high --uri tcp://127.0.0.1:10204.
Sep 25 23:03:50 brutus wyoming-piper[873459]: INFO:wyoming_piper.__main__:Ready
```

I'm not sure what to make of this 😓
