From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkmanager: cannot connect to WPA-EAP Wi-Fi due to /etc/ssl/certs/ca-bundle.crt being "invalid"
Date: Sun, 04 Jan 2026 01:27:49 +0000
Message-ID: <476757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476757
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I cannot connect to a WPA-EAP Wi-Fi when attempting to use `/etc/ssl/certs/ca-bundle.crt` as CA certificate file (for authenticating the RADIUS server). In the journal, it logs that the `ca-cert` is invalid (see log message below).

However, the very same NetworkManager can connect just fine to the very same Wi-Fi when modifying the CA file so it just contains the single CA certificate which is required (see example below).

I assume that this is caused because NetworkManager cannot parse the `ca-bundle.crt` (see below for my debugging results).

### Steps to reproduce

1. configure a NetworkManager profile with WPA-EAP using `/etc/ssl/certs/ca-bundle.crt`
2. test to connect to it & see that it fails
3. copy the `ca-bundle.crt` to `/` & modify it to only contain the single CA
4. adapt the NetworkManager profile
5. reconnect to Wi-Fi & see that it works

### Expected behaviour

NetworkManager just connects to the WiFi.

### Screenshots

_No response_

### Relevant log output
```console
When trying to connect to the Wi-Fi using the ca-bundle profile, NetworkManager cannot connect to the network and logs following to the journal:

Jan 04 00:54:43 x13yz NetworkManager[5655]: <warn>  [1767488083.3757] device (wlp0s20f3): Activation: failed for connection 'KIT'
Jan 04 00:54:46 x13yz NetworkManager[5655]: <error> [1767488086.0662] device (wlp0s20f3): Activation: (wifi) couldn't build wireless configuration: 802-11-wireless-security: key 'ca_cert' and/or its contained value is invalid
```
### Additional context

NetworkManager profile & modified CA file

This is my NetworkManager profile I configured it via the UI & then copied this file from `/etc/NetworkManager/system-connections` with my username truncated:
```ini
[connection]
id=KIT
uuid=87fa8df0-5497-4743-ac6e-22bf1e1e0394
type=wifi
permissions=user:zocker:;

[wifi]
mode=infrastructure
ssid=KIT

[wifi-security]
key-mgmt=wpa-eap

[802-1x]
anonymous-identity=anonymous@kit.edu
ca-cert=/etc/ssl/certs/ca-certificates.crt
domain-suffix-match=radius-wlan.scc.kit.edu
eap=ttls;
identity=uabcd@kit.edu
password-flags=1
phase2-auth=pap

[ipv4]
method=auto

[ipv6]
addr-gen-mode=stable-privacy
method=auto

[proxy]
```
After filtering, the CA file which NetworkManager can parse looks like this:
```
T-TeleSec GlobalRoot Class 2
-----BEGIN CERTIFICATE-----
MIIDwzCCAqugAwIBAgIBATANBgkqhkiG9w0BAQsFADCBgjELMAkGA1UEBhMCREUx
KzApBgNVBAoMIlQtU3lzdGVtcyBFbnRlcnByaXNlIFNlcnZpY2VzIEdtYkgxHzAd
BgNVBAsMFlQtU3lzdGVtcyBUcnVzdCBDZW50ZXIxJTAjBgNVBAMMHFQtVGVsZVNl
YyBHbG9iYWxSb290IENsYXNzIDIwHhcNMDgxMDAxMTA0MDE0WhcNMzMxMDAxMjM1
OTU5WjCBgjELMAkGA1UEBhMCREUxKzApBgNVBAoMIlQtU3lzdGVtcyBFbnRlcnBy
aXNlIFNlcnZpY2VzIEdtYkgxHzAdBgNVBAsMFlQtU3lzdGVtcyBUcnVzdCBDZW50
ZXIxJTAjBgNVBAMMHFQtVGVsZVNlYyBHbG9iYWxSb290IENsYXNzIDIwggEiMA0G
CSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCqX9obX+hzkeXaXPSi5kfl82hVYAUd
AqSzm1nzHoqvNK38DcLZSBnuaY/JIPwhqgcZ7bBcrGXHX+0CfHt8LRvWurmAwhiC
FoT6ZrAIxlQjgeTNuUk/9k9uN0goOA/FvudocP05l03Sx5iRUKrERLMjfTlH6VJi
1hKTXrcxlkIF+3anHqP1wvzpesVsqXFP6st4vGCvx9702cu+fjOlbpSD8DT6Iavq
jnKgP6TeMFvvhk1qlVtDRKgQFRzlAVfFmPHmBiiRqiDFt1MmUUOyCxGVWOHAD3bZ
wI18gfNycJ5v/hqO2V81xrJvNHy+SE/iWjnX2J14np+GPgNeGYtEotXHAgMBAAGj
QjBAMA8GA1UdEwEB/wQFMAMBAf8wDgYDVR0PAQH/BAQDAgEGMB0GA1UdDgQWBBS/
WSA2AHmgoCJrjNXyYdK4LMuCSjANBgkqhkiG9w0BAQsFAAOCAQEAMQOiYQsfdOhy
NsZt+U2e+iKo4YFWz827n+qrkRk4r6p8FU3ztqONpfSO9kSpp+ghla0+AGIWiPAC
uvxhI+YzmzB6azZie60EI4RYZeLbK4rnJVM3YlNfvNoBYimipidx5joifsFvHZVw
IEoHNN/q/xWA5brXethbdXwFeilHfkCoMRN3zUA7tFFHei4R40cR3p1m0IvVVGb6
g1XqfMIpiRvpb7PO4gWEyS8+eIVibslfwXhjdFjASBgMmTnrpMwatXlajRWc2BQN
9noHV8cigwUtPJslJj0Ys6lDfMjIq2SPDqO/nBudMNva0Bkuqjzx+zOAduTNrRlP
BSeOE6Fuwg==
-----END CERTIFICATE-----

Trusted for:
  - 1.3.6.1.5.5.7.3.1 (RFC5280: serverAuth key usage)
  - 1.3.6.1.5.5.7.3.4 (RFC5280: emailProtection key usage)
-----BEGIN TRUSTED CERTIFICATE-----
MIIDwzCCAqugAwIBAgIBATANBgkqhkiG9w0BAQsFADCBgjELMAkGA1UEBhMCREUx
KzApBgNVBAoMIlQtU3lzdGVtcyBFbnRlcnByaXNlIFNlcnZpY2VzIEdtYkgxHzAd
BgNVBAsMFlQtU3lzdGVtcyBUcnVzdCBDZW50ZXIxJTAjBgNVBAMMHFQtVGVsZVNl
YyBHbG9iYWxSb290IENsYXNzIDIwHhcNMDgxMDAxMTA0MDE0WhcNMzMxMDAxMjM1
OTU5WjCBgjELMAkGA1UEBhMCREUxKzApBgNVBAoMIlQtU3lzdGVtcyBFbnRlcnBy
aXNlIFNlcnZpY2VzIEdtYkgxHzAdBgNVBAsMFlQtU3lzdGVtcyBUcnVzdCBDZW50
ZXIxJTAjBgNVBAMMHFQtVGVsZVNlYyBHbG9iYWxSb290IENsYXNzIDIwggEiMA0G
CSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCqX9obX+hzkeXaXPSi5kfl82hVYAUd
AqSzm1nzHoqvNK38DcLZSBnuaY/JIPwhqgcZ7bBcrGXHX+0CfHt8LRvWurmAwhiC
FoT6ZrAIxlQjgeTNuUk/9k9uN0goOA/FvudocP05l03Sx5iRUKrERLMjfTlH6VJi
1hKTXrcxlkIF+3anHqP1wvzpesVsqXFP6st4vGCvx9702cu+fjOlbpSD8DT6Iavq
jnKgP6TeMFvvhk1qlVtDRKgQFRzlAVfFmPHmBiiRqiDFt1MmUUOyCxGVWOHAD3bZ
wI18gfNycJ5v/hqO2V81xrJvNHy+SE/iWjnX2J14np+GPgNeGYtEotXHAgMBAAGj
QjBAMA8GA1UdEwEB/wQFMAMBAf8wDgYDVR0PAQH/BAQDAgEGMB0GA1UdDgQWBBS/
WSA2AHmgoCJrjNXyYdK4LMuCSjANBgkqhkiG9w0BAQsFAAOCAQEAMQOiYQsfdOhy
NsZt+U2e+iKo4YFWz827n+qrkRk4r6p8FU3ztqONpfSO9kSpp+ghla0+AGIWiPAC
uvxhI+YzmzB6azZie60EI4RYZeLbK4rnJVM3YlNfvNoBYimipidx5joifsFvHZVw
IEoHNN/q/xWA5brXethbdXwFeilHfkCoMRN3zUA7tFFHei4R40cR3p1m0IvVVGb6
g1XqfMIpiRvpb7PO4gWEyS8+eIVibslfwXhjdFjASBgMmTnrpMwatXlajRWc2BQN
9noHV8cigwUtPJslJj0Ys6lDfMjIq2SPDqO/nBudMNva0Bkuqjzx+zOAduTNrRlP
BSeOE6FuwjAWMBQGCCsGAQUFBwMBBggrBgEFBQcDBA==
-----END TRUSTED CERTIFICATE-----
```
When NetworkManager fails to connect to the network, it logs following to the journal:
```
Jan 04 00:54:43 x13yz NetworkManager[5655]: <warn>  [1767488083.3757] device (wlp0s20f3): Activation: failed for connection 'KIT'
Jan 04 00:54:46 x13yz NetworkManager[5655]: <error> [1767488086.0662] device (wlp0s20f3): Activation: (wifi) couldn't build wireless configuration: 802-11-wireless-security: key 'ca_cert' and/or its contained value is invalid
```
The only option from `security.pki` I modify for my config is `security.pki.caCertificateBlacklist` which you can read [here](https://github.com/Zocker1999NET/server/blob/aaa36cb0f63f62285ba924ba0cd7d075e11a554f/nix/nixosProfiles/common.nix#L124-L158).

I want to mention that connecting the Wifi worked before just fine while using the ca-certificates.crt on NixOS `25.11.20251206.d9bc5c7`. EDIT: And it still works with my last config I built with NixOS `25.11.20251206.d9bc5c7`.

While debugging this issue, I verified that just copying the `ca-bundle.crt` to `/` is not enough, so it seems to me that NetworkManager cannot parse that file.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251228.9ef2612`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xhgq6c23wj99i1yb77vjb12i95dkbf30-source`

### Notify maintainers

@jtojnar @Frontear

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476757
