From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Wed, 20 May 2026 09:47:44 +0000
Message-ID: <441531.c4496952706@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-4496952706
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `llama-cpp-vulkan` I solved with this:
```nix
systemd.services.llama-cpp = {
    environment = {
      XDG_CACHE_HOME = "/var/cache/llama-cpp";
      MESA_SHADER_CACHE_DIR = "/var/cache/llama-cpp";
    };
  };
```

Using `serviceConfig.CacheDirectory` fails to me
