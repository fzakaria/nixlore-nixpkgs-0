From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: `go_build_info` version
Date: Sat, 20 Sep 2025 09:42:24 +0000
Message-ID: <444367.c3314860337@nixpkgs.nixlore.dev>
In-Reply-To: <444367@nixpkgs.nixlore.dev>
References: <444367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444367#issuecomment-3314860337
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this behavior is documented here: https://pkg.go.dev/github.com/prometheus/client_golang/prometheus/collectors#NewBuildInfoCollector

i tried the something with the official binary release, and the same problem persists:

```console
$ cat caddyfile
{
    metrics
}
$ ./caddy_2.10.2_mac_arm64/caddy run --config caddyfile --adapter caddyfile
$ curl -s http://localhost:2019/metrics | grep go_build_info
# HELP go_build_info Build information about the main Go module.
# TYPE go_build_info gauge
go_build_info{checksum="",path="caddy",version="(devel)"} 1
```

as a temporary solution, you could write a patch to replace https://github.com/caddyserver/caddy/blob/551f793700fe1550845c824470b623fd1aa03d36/context.go#L112 `collectors.NewBuildInfoCollector()` to a custom build info collector to read from `"-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"`

im closing this as this is a upstream bug
