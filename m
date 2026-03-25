From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Wed, 25 Mar 2026 05:53:00 +0000
Message-ID: <488117.c4123989552@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4123989552
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this @yuannan, and great question! I appreciate you taking the time to review — I know testing multi-instance stuff without multiple GPUs is tricky.

**To answer your question directly:** yes, each instance is an independent systemd service that loads its model at boot and stays resident. They're fully isolated via `DynamicUser=true`, separate `StateDirectory`/`CacheDirectory`, and independent port bindings. You can `systemctl stop/start` any individual instance without affecting the others.

I've been running this multi-instance setup in daily use on a separate machine with two GPUs (AMD MI50 + W7500), each serving a different model size. Here's the token usage since the services were last started:

| GPU | Prompt (input) | Generated (output) | Total |
|-----|---------------|-------------------|-------|
| MI50 (`:8090`) large model | 3.0M | 4.0M | 7.0M |
| W7500 (`:8091`) small model | 3.4M | 824K | 4.2M |
| **Combined** | **6.4M** | **4.8M** | **11.2M** |

Both instances have been stable and fully independent — stopping/restarting one has no effect on the other.

---

**The good news is you don't need multiple GPUs to test this.** The module works equally well with CPU-only instances. Here's a minimal config that spins up 4 CPU-only instances — could possibly be useful for verifying the multi-instance behavior:
```nix
services.llama-cpp.instances = builtins.listToAttrs (map (i: {
  name = "cpu-${toString i}";
  value = {
    enable = true;
    port = 8090 + i;       # 8091..8094
    contextSize = 2048;
    enableMetrics = true;
    hfRepo = "Qwen/Qwen2.5-3B-Instruct-GGUF";
    hfFile = "qwen2.5-3b-instruct-q4_k_m.gguf";
  };
}) (lib.range 1 4));
```
Each instance uses ~2.2 GB RAM with this small model. The module auto-detects that the default `llama-cpp` package has no GPU support and sets `--gpu-layers 0` automatically, and applies tighter security hardening for CPU-only instances (`PrivateDevices=true`, `ProcSubset=pid`, no `DeviceAllow`).

I'm also running this exact CPU config on a test machine right now (4 CPU instances + 1 GPU instance). Here's what the generated systemd unit looks like for a CPU instance:

systemctl cat llama-cpp-cpu-1.service
```ini
[Unit]
After=network.target
Description=LLaMA C++ server (cpu-1)

[Service]
CacheDirectory=llama-cpp-cpu-1
CapabilityBoundingSet=
DynamicUser=true
ExecStart="/nix/store/…-llama-cpp-8401/bin/llama-server" "--log-disable" "--host" "0.0.0.0" "--port" "8091" "--gpu-layers" "0" "--ctx-size" "2048" "--metrics" "--hf-repo" "Qwen/Qwen2.5-3B-Instruct-GGUF" "--hf-file" "qwen2.5-3b-instruct-q4_k_m.gguf"
KillSignal=SIGINT
LockPersonality=true
MemoryDenyWriteExecute=true
NoNewPrivileges=true
PrivateDevices=true
PrivateTmp=true
PrivateUsers=true
ProcSubset=pid
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=invisible
ProtectSystem=strict
RemoveIPC=true
Restart=on-failure
RestartSec=300
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
StateDirectory=llama-cpp-cpu-1
SystemCallArchitectures=native
SystemCallErrorNumber=EPERM
SystemCallFilter=@system-service ~@privileged
Type=idle
UMask=0077

[Install]
WantedBy=multi-user.target
```
And here's `systemd-analyze security` scoring 1.2/10 exposure for CPU instances (1.4 for GPU — slightly higher due to device access):
```
→ Overall exposure level for llama-cpp-cpu-1.service: 1.2 OK 🙂
→ Overall exposure level for llama-cpp-rtx3070.service: 1.4 OK 🙂
```
All 5 instances running and healthy:

systemctl status llama-cpp-cpu-{1,2,3,4} llama-cpp-rtx3070
```
● llama-cpp-cpu-1.service - LLaMA C++ server (cpu-1)
     Loaded: loaded (…; enabled)
     Active: active (running)
     Memory: 2.2G
     CGroup: └─28875 llama-server --port 8091 --gpu-layers 0 --ctx-size 2048 …

● llama-cpp-cpu-2.service - LLaMA C++ server (cpu-2)
     Loaded: loaded (…; enabled)
     Active: active (running)
     Memory: 2.2G
     CGroup: └─28876 llama-server --port 8092 --gpu-layers 0 --ctx-size 2048 …

● llama-cpp-cpu-3.service - LLaMA C++ server (cpu-3)
     Loaded: loaded (…; enabled)
     Active: active (running)
     Memory: 2.2G
     CGroup: └─28877 llama-server --port 8093 --gpu-layers 0 --ctx-size 2048 …

● llama-cpp-cpu-4.service - LLaMA C++ server (cpu-4)
     Loaded: loaded (…; enabled)
     Active: active (running)
     Memory: 2.2G
     CGroup: └─28878 llama-server --port 8094 --gpu-layers 0 --ctx-size 2048 …

● llama-cpp-rtx3070.service - LLaMA C++ server (rtx3070)
     Loaded: loaded (…; enabled)
     Active: active (running)
     Memory: 2.4G
     CGroup: └─28870 llama-server --port 8090 --gpu-layers 99 --ctx-size 8192 …
```
```bash
$ for p in 8090 8091 8092 8093 8094; do echo -n "localhost:$p/health → "; curl -sf http://localhost:$p/health; echo; done

localhost:8090/health → {"status":"ok"}
localhost:8091/health → {"status":"ok"}
localhost:8092/health → {"status":"ok"}
localhost:8093/health → {"status":"ok"}
localhost:8094/health → {"status":"ok"}
```
Sample inference response from one of the CPU instances:
```json
$ curl -s http://localhost:8091/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"messages":[{"role":"user","content":"Say hello in one word."}],"max_tokens":16}'

{
    "choices": [
        {
            "finish_reason": "stop",
            "index": 0,
            "message": {
                "role": "assistant",
                "content": "Hi."
            }
        }
    ],
    "model": "Qwen_Qwen2.5-3B-Instruct-GGUF_qwen2.5-3b-instruct-q4_k_m.gguf",
    "object": "chat.completion",
    "usage": {
        "completion_tokens": 3,
        "prompt_tokens": 35,
        "total_tokens": 38
    }
}
```
---

**Testing summary:**

- **NixOS VM test** (`nix-build -A nixosTests.llama-cpp`): passes — verifies service unit directives (`DynamicUser`, `NoNewPrivileges`, `ProtectSystem`, etc.), CPU-only hardening (`PrivateDevices=true`, no `DeviceAllow`), and all CLI flags in `ExecStart`. The latest commit also updated this test for the multi-instance API and added assertions that the new `llama-cpp-verify` script is installed and contains the expected instance data.
- **Real hardware (5 instances)**: 4 CPU + 1 GPU instance deployed via `nixos-rebuild switch`, all services active, health/metrics/slots endpoints responding, inference confirmed on all 5
- **Production use (2-GPU machine)**: 11.2M tokens served across two GPU instances (MI50 + W7500) with independent models, running stably in daily use

---

If testing locally isn't practical, another option might be to tag someone from the NixOS ML/CUDA community who could help exercise it — happy to help coordinate that if useful.

Let me know if there's anything else I can provide!
