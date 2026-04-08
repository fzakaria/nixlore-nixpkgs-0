From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: PrivateDevices interferes with GPU monitoring
Date: Wed, 08 Apr 2026 16:55:08 +0000
Message-ID: <507976.c4207968281@nixpkgs.nixlore.dev>
In-Reply-To: <507976@nixpkgs.nixlore.dev>
References: <507976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507976#issuecomment-4207968281
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it! I had a `lib.mkForce false` in my config so I didn't notice the problem...

Regardin the new option: AFAIK custom ones should only be added only if we can't figure out a solution with existing ones. Looking through the [docs](https://beszel.dev/guide/gpu#environment-variables) I found two variables: `GPU_COLLECTOR` and `SKIP_GPU`.
- A naive approach would be to document the `SKIP_GPU` variable under `services.beszel.agent.environment` and do something like `PrivateDevices = !cfg.smartmon.enable || cfg.environment.SKIP_GPU;` (hope I got the logic right). While it is simple and would get the job done, I am not sure if it is needed for AMD or Intel GPUs, or other tools besides `nvidia-smi`.
- A tailored solution would be to check if `nvidia-smi` is inside the string of `services.beszel.agent.environment.GPU_COLLECTOR`. This assumes that only `nvidia-smi` needs this option (besides smartmon).

Since GPUs have had more configuration options since the module was introduced, we could consider implementing a suboptions `services.beszel.agent.gpu.<option>` to manage them with sensible defaults.
