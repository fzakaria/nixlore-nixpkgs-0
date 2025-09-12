From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Fri, 12 Sep 2025 03:28:41 +0000
Message-ID: <441531.c3283517940@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-3283517940
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was running into the same. Quickly:

Seems the cache dir location is getting set by [this function](https://github.com/ggml-org/llama.cpp/blob/704d90c987cdf00751567b2088c4e54742aa2d3f/common/common.cpp#L852-L881), with the `//.cache` being the result of reaching the `cache_directory = std::getenv("HOME") + std::string("/.cache/");` branch.

Setting the following additional attrs silences the cache failure message for me, yet to confirm it is working as expected / desired.
```nix
systemd.services.llama-cpp = {
  environment.XDG_CACHE_HOME = "/var/cache/llama.cpp";
  serviceConfig.CacheDirectory = "llama.cpp";
};
```

Setting the earlier-checked `LLAMA_CACHE` var in `XDG_CACHE_HOME`'s stead does *not* appear to work for me; issue with the missing `std::` namespace prefix?
