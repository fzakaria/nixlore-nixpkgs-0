From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Fri, 25 Sep 2026 13:16:45 +0000
Message-ID: <543621.r5318088779@nixpkgs.nixlore.dev>
In-Reply-To: <543621@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#pullrequestreview-5318088779
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

something is swallowing the output maybe the `--quiet` flag?

bare bin/navidrome call
```
❯ /nix/store/1m29k36q9cafbwryy3jhlha9cy6zlag7-navidrome-0.64.1/bin/navidrome --configfile /nix/store/bhjwf6hyxkhmqq54pzil50y2nm0aandr-navidrome.json --help
Navidrome is a self-hosted music server and streamer.
Complete documentation is available at https://www.navidrome.org/docs

Usage:
  navidrome [flags]
  navidrome [command]

Available Commands:
  artwork     Inspect and re-resolve artwork
  backup      Create, restore and prune database backups
  completion  Generate the autocompletion script for the specified shell
  doctor      Check your Navidrome installation for problems
  help        Help about any command
  inspect     Inspect tags
  missing     Manage missing files
  pls         Export playlists
  plugin      Manage and inspect plugins
  scan        Scan music folder
  search      Search index maintenance
  service     Manage Navidrome as a service
  user        Administer users

Flags:
  -a, --address string                  IP address to bind to (default "0.0.0.0")
      --albumplaycountmode string       how to compute playcount for albums. absolute (default) or normalized (default "absolute")
      --autoimportplaylists             enable/disable .m3u playlist auto-import` (default true)
      --baseurl string                  base URL to configure Navidrome behind a proxy (ex: /music or http://my.server.com)
      --cachefolder string              folder to store cache data (transcoding, images...), needs write access
  -c, --configfile string               config file (default "./navidrome.toml")
      --datafolder string               folder to store application data (DB), needs write access (default ".")
      --enabletranscodingcancellation   enables transcoding context cancellation
      --enabletranscodingconfig         enables transcoding configuration in the UI
  -h, --help                            help for navidrome
      --imagecachesize string           size of image (art work) cache. set to 0 to disable cache (default "100MB")
      --logfile string                  log file path, if not set logs will be printed to stderr
  -l, --loglevel string                 log level, possible values: error, info, debug, trace (default "info")
      --musicfolder string              folder where your music is stored (default "music")
  -n, --nobanner                        don't show banner
  -p, --port int                        HTTP port Navidrome will listen to (default 4533)
      --prometheus.enabled              enable/disable prometheus metrics endpoint
      --prometheus.metricspath string   http endpoint for prometheus metrics (default "/metrics")
      --scaninterval duration           how frequently to scan for changes in your music library
      --sessiontimeout duration         how long Navidrome will wait before closing web ui idle sessions (default 48h0m0s)
      --tlscert string                  optional path to a TLS cert file (enables HTTPS listening)
      --tlskey string                   optional path to a TLS key file (enables HTTPS listening)
      --transcodingcachesize string     size of transcoding cache (default "100MB")
      --uiloginbackgroundurl string     URL to a backaground image used in the Login page (default "/backgrounds")
      --unixsocketperm string           optional file permission for the unix socket (default "0660")
  -v, --version                         version for navidrome

Use "navidrome [command] --help" for more information about a command.
```
sudo navidrome-cli call
```
❯ sudo navidrome-cli --help

tebriel in 🌐 bard in ~
```
