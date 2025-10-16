From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchtorrent: incorrectly assumes a folder is downloaded
Date: Thu, 16 Oct 2025 13:33:41 +0000
Message-ID: <452597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452597
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When invoking the fetchtorrent fetcher, it incorrectly assumes that [a directory has been downloaded](https://github.com/NixOS/nixpkgs/blob/bce664dbeaa1ec3f04251c3f16dd8b738b8e10d8/pkgs/build-support/fetchtorrent/default.nix#L39). This is not always the case. I am using this package to download Zim data files from kiwix organization, and those torrents download a single file rather than a directory of files.

### Steps to reproduce

```console
nix-prefetch \
  --verbose \
  --option extra-experimental-features flakes \
  --check-store \
  'fetchtorrent { url="https://download.kiwix.org/zim/phet/phet_gl_all_2023-04.zim.torrent"; backend="transmission"; hash=""; }'
```

### Expected behaviour

fetchtorrent can handle torrents that download a single file

### Screenshots

_No response_

### Relevant log output

```console
The fetcher will be called as follows:
> fetchtorrent {
>   backend = "transmission";
>   hash = "sha256:0000000000000000000000000000000000000000000000000000";
>   url = "https://download.kiwix.org/zim/phet/phet_gl_all_2023-04.zim.torrent";
> }

The following URLs will be fetched as part of the source:
https://download.kiwix.org/zim/phet/phet_gl_all_2023-04.zim.torrent

transmission-cli 3.00 (0)
[2025-10-16 13:24:15.642] Transmission 3.00 (0) started
[2025-10-16 13:24:15.642] RPC Server: Adding address to whitelist: 127.0.0.1
[2025-10-16 13:24:15.642] RPC Server: Adding address to whitelist: ::1
[2025-10-16 13:24:15.642] UDP: Failed to set receive buffer: requested 4194304, got 425984
[2025-10-16 13:24:15.642] UDP: Please add the line "net.core.rmem_max = 4194304" to /etc/sysctl.conf
[2025-10-16 13:24:15.642] UDP: Failed to set send buffer: requested 1048576, got 425984
[2025-10-16 13:24:15.642] UDP: Please add the line "net.core.wmem_max = 1048576" to /etc/sysctl.conf
[2025-10-16 13:24:15.642] DHT: Generating new id
[2025-10-16 13:24:15.690] web: will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-10-16 13:24:15.691] web: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-10-16 13:24:15.691] web: NB: invalid certs will show up as 'Could not connect to tracker' like many other errors
[2025-10-16 13:24:15.976] Port Forwarding (NAT-PMP): initnatpmp succeeded (0)
[2025-10-16 13:24:15.976] Port Forwarding (NAT-PMP): sendpublicaddressrequest succeeded (2)
[2025-10-16 13:24:23.983] Port Forwarding: State changed from "Not forwarded" to "Starting"
[2025-10-16 13:24:24.713] Saved "/build/.config/transmission/torrents/67a73f792b7a167c285a26aeeb76caf0896e565e.torrent"
[2025-10-16 13:24:24.713] phet_gl_all_2023-04.zim: Pausing
[2025-10-16 13:24:24.713] Changed open file limit from 1048576 to 1024
[2025-10-16 13:24:24.713] Saved "/build/.config/transmission/resume/67a73f792b7a167c285a26aeeb76caf0896e565e.resume"
[2025-10-16 13:24:24.713] phet_gl_all_2023-04.zim: Queued for verification
[2025-10-16 13:24:24.713] phet_gl_all_2023-04.zim: Verifying torrent
Progress: 99.1%, dl from 0 of 0 peers (2.40 M[2025-10-16 13:24:35.509] phet_gl_all_2023-04.zim: State changed from "Incomplete" to "Complete"
[2025-10-16 13:24:35.509] Saved "/build/.config/transmission/resume/67a73f792b7a167c285a26aeeb76caf0896e565e.resume"
[2025-10-16 13:24:35.509] phet_gl_all_2023-04.zim: Calling script "/nix/store/iwlsk0iw1acnv4ibr9dspk5dbrpjb6jh-fetch-bittorrent-done.sh"
mv: cannot stat '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory/*/*': No such file or directory
removed '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory/phet_gl_all_2023-04.zim'
removed directory '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory'
Terminated                 transmission-cli --port "$port" --portmap --finish /nix/store/iwlsk0iw1acnv4ibr9dspk5dbrpjb6jh-fetch-bittorrent-done.sh --download-dir "$downloadedDirectory" --config-dir "$HOME"/.config/transmission "$url"
/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent
```

### Additional context

When I provide a postUnpack script that moves the zim file into a temporary directory under the output, then it succeeds:

```console
The fetcher will be called as follows:
> fetchtorrent {
>   backend = "transmission";
>   hash = "sha256:0000000000000000000000000000000000000000000000000000";
>   postUnpack = "mkdir -p $downloadedDirectory/tmp; mv $downloadedDirectory/*.zim $downloadedDirectory/tmp";
>   url = "https://download.kiwix.org/zim/phet/phet_gl_all_2023-04.zim.torrent";
> }

The following URLs will be fetched as part of the source:
https://download.kiwix.org/zim/phet/phet_gl_all_2023-04.zim.torrent

transmission-cli 3.00 (0)
[2025-10-16 13:26:06.290] Transmission 3.00 (0) started
[2025-10-16 13:26:06.290] RPC Server: Adding address to whitelist: 127.0.0.1
[2025-10-16 13:26:06.290] RPC Server: Adding address to whitelist: ::1
[2025-10-16 13:26:06.290] UDP: Failed to set receive buffer: requested 4194304, got 425984
[2025-10-16 13:26:06.290] UDP: Please add the line "net.core.rmem_max = 4194304" to /etc/sysctl.conf
[2025-10-16 13:26:06.290] UDP: Failed to set send buffer: requested 1048576, got 425984
[2025-10-16 13:26:06.290] UDP: Please add the line "net.core.wmem_max = 1048576" to /etc/sysctl.conf
[2025-10-16 13:26:06.290] DHT: Generating new id
[2025-10-16 13:26:06.339] web: will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-10-16 13:26:06.339] web: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-10-16 13:26:06.339] web: NB: invalid certs will show up as 'Could not connect to tracker' like many other errors
[2025-10-16 13:26:06.623] Port Forwarding (NAT-PMP): initnatpmp succeeded (0)
[2025-10-16 13:26:06.623] Port Forwarding (NAT-PMP): sendpublicaddressrequest succeeded (2)
[2025-10-16 13:26:14.630] Port Forwarding: State changed from "Not forwarded" to "Starting"
[2025-10-16 13:26:15.361] Saved "/build/.config/transmission/torrents/67a73f792b7a167c285a26aeeb76caf0896e565e.torrent"
[2025-10-16 13:26:15.361] phet_gl_all_2023-04.zim: Pausing
[2025-10-16 13:26:15.361] Changed open file limit from 1048576 to 1024
[2025-10-16 13:26:15.362] Saved "/build/.config/transmission/resume/67a73f792b7a167c285a26aeeb76caf0896e565e.resume"
[2025-10-16 13:26:15.362] phet_gl_all_2023-04.zim: Queued for verification
[2025-10-16 13:26:15.362] phet_gl_all_2023-04.zim: Verifying torrent
Progress: 81.1%, dl from 0 of 0 peers ([2025-10-16 13:26:35.161] DHT: Attempting bootstrap from dht.transmissionbt.com
Progress: 81.[2025-10-16 13:28:14.660] Port Forwarding: State changed from "Starting" to "???"
Progress: 81.1%, dl from[2025-10-16 13:28:36.000] phet_gl_all_2023-04.zim: Starting IPv4 DHT announce (poor, 35 nodes)
Progress: 84.1%, dl from 0 of 0 peers (344 kB/s), [2025-10-16 13:30:20.258] phet_gl_all_2023-04.zim: State changed from "Incomplete" to "Complete"
[2025-10-16 13:30:20.258] Saved "/build/.config/transmission/resume/67a73f792b7a167c285a26aeeb76caf0896e565e.resume"
[2025-10-16 13:30:20.258] phet_gl_all_2023-04.zim: Calling script "/nix/store/xvjpvyjjk43l2gdv8msp13kacpprzswi-fetch-bittorrent-done.sh"
renamed '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory/tmp/phet_gl_all_2023-04.zim' -> '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/phet_gl_all_2023-04.zim'
removed directory '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory/tmp'
removed directory '/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/downloadedDirectory'
Terminated                 transmission-cli --port "$port" --portmap --finish /nix/store/xvjpvyjjk43l2gdv8msp13kacpprzswi-fetch-bittorrent-done.sh --download-dir "$downloadedDirectory" --config-dir "$HOME"/.config/transmission "$url"
/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent
/nix/store/p8m6ddqgz6468ryg34mqs8k2hb5z5yg6-bittorrent/phet_gl_all_2023-04.zim
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452597
