From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lychee: 0.23.0 -> 0.24.1
Date: Wed, 29 Apr 2026 14:08:12 +0000
Message-ID: <514684.c4344493503@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684#issuecomment-4344493503
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth The test [lychee/tests/fail-emptyDirectory.nix](https://github.com/NixOS/nixpkgs/blob/bb13f2a3152c18e57254eb349f5b79a62937078b/pkgs/by-name/ly/lychee/tests/fail-emptyDirectory.nix) seems to be failing. I'm really not quite sure why this test fails now. It might be because nginx behaves differently compared to when the test was written?

I feel like this isn't a problem by lychee itself but with the test setup. nginx replies with 404 as it doesn't find a file, lychee in turn simply reports the 404 Not Found status.

Logs
```
[2mexample # [   11.418615] nginx[1182]: 2026/04/29 10:21:44 [error] 1182#1182: *2 open() "/var/www/example/foo.html" failed (2: No such file or directory), client: 2001:db8:1::1, server: example, request: "GET /foo.html HTTP/1.1", host: "example"[0m
[2mclient # Issues found in 1 input. Find details below.[0m
[2mclient # [0m
[2mclient # [/nix/store/b26jpnlmz62d1q7x3krdbwliy33vlk63-site/dist/index.html]:[0m
[2mclient # [404] http://example/foo.html (at 1:22) | Rejected status code: 404 Not Found (configurable with "accept" option)[0m
[2mclient # [0m
[2mclient # 🔍 2 Total (in 42ms) 🔗 2 Unique ✅ 1 OK 🚫 1 Error[0m
[2mclient # [0m
client: (finished: must succeed: 
    exec 1>&2
    r=0
    /nix/store/lxadfz1n6cr6ckl5d2iky5nwfhl5i0cp-run-lychee-online/bin/run-lychee-online || {
      r=$?
    }
    if [[ $r -ne 2 ]]; then
        echo "lycheeLinkCheck unexpected exit code $r"
        exit 1
    fi
, in 0.23 seconds)
example: [1m[32mmust succeed: 
    echo '<h1>foo</h1>' > /var/www/example/foo.html
[0m
example: (finished: must succeed: 
    echo '<h1>foo</h1>' > /var/www/example/foo.html
, in 0.02 seconds)
```
