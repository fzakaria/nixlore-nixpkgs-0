From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Tue, 10 Mar 2026 22:17:05 +0000
Message-ID: <492341.c4034817188@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4034817188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin doesn't even get as far as I'm getting on linux:
> 
> ```
> $ nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.1.203
> [08:57:11.061] main:480 Binding to 192.168.1.101 [en0] with mask 0xffffff00
> WARNING: /nix/store/xx3b40mrg05qlm8ibnxvz8v3yn558l4c-libraop-0-unstable-2026-02-09/bin/cliraop is loading libcrypto in an unsafe way
> Abort trap: 6              nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.1.203
> ```
> 
> Confirmed that a non-nix source build works on aarch64-darwin (successfully streams a song).

I cannot really test this as I have neither an aarch64 device to test (it may be due to the warning, I don't get that on Linux) nor a device which needs pairing 😅 Sorry

Edit: I just remembered that I have access to a shairport sync deployment and that just logs:

```
 ➜ ./result/bin/cliraop -pair 172.22.99.209
[23:15:52.752] main:480 Binding to 172.22.99.118 [eth0] with mask 0xffffff00
Pairing with device at 172.22.99.209:7000
waiting for device to show PIN code...
device did not respond to pairing request (response: 400)
Pairing failed.
```

So, seems to work? The error handling is just not great. If you supply a dns name it just dies with exit code 141.
