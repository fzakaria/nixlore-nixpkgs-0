From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Tue, 17 Mar 2026 19:02:38 +0000
Message-ID: <492341.c4077337821@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4077337821
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, beyond the "crash if firewall is on" issue, libraop seems to be just really buggy software. Started seeing crashes with a new error on darwin-aarch64 that seemed unrelated to the recent commits (because I was also seeing it with my local branch, which has seen no changes and was previously working):

```console
$ nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.0.14
[08:21:22.234] main:480 Binding to 192.168.0.101 [en0] with mask 0xffffff00
Pairing with device at 192.168.0.14:7000
[08:21:22.236] http_send:1133 HTTP send() error:POST /pair-pin-start HTTP/1.1
Connection: keep-alive
Content-Type: application/octet-stream

 4294967295 (strlen=97)
Pairing failed.
```

Sure enough a reboot resolved the issue. Just posting for searchability in case someone else starts seeing this -- it seems unrelated to this PR AFAICT.
