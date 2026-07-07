From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 07 Jul 2026 18:02:09 +0000
Message-ID: <515744.r4647703461@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#pullrequestreview-4647703461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running comfyui on my server with a very simple systemd unit and ran into this problem:
```
Jul 07 20:01:35 hydrogen comfyui[3169713]: INFO:root:NOTE: comfy-aimdo is currently only support for Nvidia GPUs
Jul 07 20:01:35 hydrogen comfyui[3169713]: NOTE: comfy-aimdo is currently only support for Nvidia GPUs
Jul 07 20:01:35 hydrogen comfyui[3169713]: Traceback (most recent call last):
Jul 07 20:01:35 hydrogen comfyui[3169713]:   File "/nix/store/v4m4xsl9mszpygbbhddhl3vnd1z44pg9-comfyui-0.20.1/share/comfyui/main.py", line 184, in <module>
Jul 07 20:01:35 hydrogen comfyui[3169713]:     execute_prestartup_script()
Jul 07 20:01:35 hydrogen comfyui[3169713]:     ~~~~~~~~~~~~~~~~~~~~~~~~~^^
Jul 07 20:01:35 hydrogen comfyui[3169713]:   File "/nix/store/v4m4xsl9mszpygbbhddhl3vnd1z44pg9-comfyui-0.20.1/share/comfyui/main.py", line 147, in execute_prestartup_script
Jul 07 20:01:35 hydrogen comfyui[3169713]:     possible_modules = os.listdir(custom_node_path)
Jul 07 20:01:35 hydrogen comfyui[3169713]: FileNotFoundError: [Errno 2] No such file or directory: '/.local/share/comfyui/custom_nodes'
```
Also I am not sure if this is relevant:
```
INFO:root:comfy-aimdo failed to load: /nix/store/h1lf19ibg5hr0bx9mh9rzwam1fhvxm2x-python3.13-comfy-aimdo-0.2.14/lib/python3.13/site-packages/comfy_aimdo/aimdo.so: cannot open shared object file: No such file or directory
Jul 07 20:01:35 hydrogen comfyui[3169713]: comfy-aimdo failed to load: /nix/store/h1lf19ibg5hr0bx9mh9rzwam1fhvxm2x-python3.13-comfy-aimdo-0.2.14/lib/python3.13/site-packages/comfy_aimdo/aimdo.so: cannot open shared object file: No such file or directory
```
