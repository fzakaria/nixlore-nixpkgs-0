From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 22:14:37 +0000
Message-ID: <508301.c4217976742@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4217976742
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small correction: `GPU_COLLECTOR = [ "intel_gpu_top" ];` (It has to be a list, but the resulting error would be clear enough to know what happened).

Merges can take a while, especially since I am waiting on feedback for my implementation! Some big changes were made and I would like everyone to give their comments on it.

Buut, if you want, just create a custom beszel agent module and run it yourself!
To do so, you need to disable the provided one first. I am usually having one of those to test PRs and make my own changes on top of them to make them work!
Create a file, for example `beszel/module.nix` with:
```nix
{...}:
{
  disabledModules = [ "services/monitoring/beszel-agent.nix" ];

  # copy here the contents of https://github.com/arunoruto/nixpkgs/blob/b09294fb36f0623609f12c639c4a0c74c4e88370/nixos/modules/services/monitoring/beszel-agent.nix
  # or whatever you like
}
```

Then I typically have a `beszel/default.nix` file which imports the local `module.nix` file and configures beszel iteself...
```nix
{...}:
{
  imports = [ ./module.nix ];

  services.beszel.agent = {
    # ...
  };
}
```

There are probably better ways to try out PRs, but this is the way I am doing it. I like it especially since I can thinker with the PR myself then!
