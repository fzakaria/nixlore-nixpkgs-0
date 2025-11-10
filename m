From: "oliverbestmann" <oliverbestmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-vulkan: init package
Date: Mon, 10 Nov 2025 11:16:41 +0000
Message-ID: <456459.c3510968041@nixpkgs.nixlore.dev>
In-Reply-To: <456459@nixpkgs.nixlore.dev>
References: <456459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456459#issuecomment-3510968041
X-GitHub-Login: oliverbestmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with `--print-build-logs` shows that vulkan can not be found. Looks like you need to at least add `++ lib.optionals enableVulkan vulkanLibs;` to `buildInputs`. Also it is `vulkanLibs` not `vulcanLibs`.

Gives:
```
time=2025-11-10T12:16:08.869+01:00 level=INFO source=types.go:112
   msg="inference compute" id=0 library=Vulkan compute=0.0 name=Vulkan0 
   description="Apple M1 Pro (G13S C0)" libdirs=ollama driver=0.0 pci_id=00:00.0
   type=iGPU total="15.5 GiB" available="9.8 GiB"
```
