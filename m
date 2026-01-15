From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Thu, 15 Jan 2026 12:08:57 +0000
Message-ID: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I cannot connect to the `eduroam` Wi-Fi network of my university when attempting to use the CA Certificate. However, using GNOME's Settings Panel and turning **on** the _No CA certificate is required_ checkbox, I am able to connect to the Wi-Fi.

Another experiment I did was switching from _nixos-unstable_ to _nixos-25.11_ and I am able to connect to the `eduroam` network with CA Certificate enabled. So I'm guessing something must have broken in between 25.11 and unstable.

### Steps to reproduce

- Setup a Wi-Fi connection with a CA Certificate
- Try to connect

### Expected behaviour

NetworkManager connects to Wi-Fi.

### Screenshots

_No response_

### Relevant log output

```console
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: EAP: Failed to initialize EAP method: vendor 0 method 25 (PEAP)
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: EAP: Failed to initialize EAP method: vendor 0 method 25 (PEAP)
12 Jan 08:38:25 wpa_supplicant: EAP-PEAP: Failed to initialize SSL.
12 Jan 08:38:25 wpa_supplicant: TLS: Failed to set TLS connection parameters
12 Jan 08:38:25 wpa_supplicant: OpenSSL: pending error: error:05880020:x509 certificate routines::BIO lib
12 Jan 08:38:25 wpa_supplicant: OpenSSL: pending error: error:10080002:BIO routines::system lib
12 Jan 08:38:25 wpa_supplicant: OpenSSL: tls_load_ca_der - Failed load CA in DER format error:80000002:system library::No such file or directory
12 Jan 08:38:25 wpa_supplicant: OpenSSL: pending error: error:05880020:x509 certificate routines::BIO lib
12 Jan 08:38:25 wpa_supplicant: OpenSSL: pending error: error:10000080:BIO routines::no such file
12 Jan 08:38:25 wpa_supplicant: OpenSSL: tls_connection_ca_cert - Failed to load root certificates error:80000002:system library::No such file or directory
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: CTRL-EVENT-EAP-PROPOSED-METHOD vendor=0 method=25
12 Jan 08:38:25 kernel: wlp0s20f3: Limiting TX power to 17 dBm as advertised by 48:8b:0a:ba:a3:4e
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
12 Jan 08:38:25 kernel: wlp0s20f3: associated
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: CTRL-EVENT-EAP-STARTED EAP authentication started
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: Associated with 48:8b:0a:ba:a3:4e
12 Jan 08:38:25 kernel: wlp0s20f3: RX AssocResp from 48:8b:0a:ba:a3:4e (capab=0x1111 status=0 aid=1)
12 Jan 08:38:25 kernel: wlp0s20f3: associate with 48:8b:0a:ba:a3:4e (try 1/3)
12 Jan 08:38:25 kernel: wlp0s20f3: authenticated
12 Jan 08:38:25 wpa_supplicant: wlp0s20f3: Trying to associate with 48:8b:0a:ba:a3:4e (SSID='eduroam' freq=5560 MHz)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480355
