From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/web-apps/websurfx.nix: error converting Lua nil to u8 (expected number or string coercible to number)
Date: Thu, 11 Jun 2026 17:06:42 +0000
Message-ID: <529636.c4683035854@nixpkgs.nixlore.dev>
In-Reply-To: <529636@nixpkgs.nixlore.dev>
References: <529636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529636#issuecomment-4683035854
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope its not the configuration managed by the module, its only the configuration produces at package build time. I was able to reproduce the error. This is the websurfx configuration the websurfx NixOS module generates.

```lua
animation = "simple-frosted-glow"
binding_ip = "127.0.0.1"
cache_expiry_time = 600
client_connection_keep_alive = 120
colorscheme = "catppuccin-mocha"
debug = false
https_adaptive_window_size = true
logging = true
number_of_https_connections = 10
operating_system_tls_certificates = true
pool_idle_connection_timeout = 30
port = 4567
production_use = false
proxy = nil
rate_limiter = {
  ["number_of_requests"] = 20,
  ["time_limit"] = 3,
}
request_timeout = 30
safe_search = 2
tcp_connection_keep_alive = 30
theme = "simple"
threads = 10
upstream_search_engines = {
  ["Bing"] = false,
  ["Brave"] = false,
  ["DuckDuckGo"] = true,
  ["LibreX"] = false,
  ["Mojeek"] = false,
  ["Searx"] = false,
  ["Startpage"] = false,
  ["Wikipedia"] = true,
  ["Yahoo"] = false,
}
```

It's missing `Qwant` and `SepiaSearch`. Thats why you have this error, I'll open a merge request to fix it.

Thanks for the report!
