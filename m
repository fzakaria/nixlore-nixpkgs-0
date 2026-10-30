From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: riseup-vpn
Date: Fri, 30 Oct 2026 01:19:16 +0000
Message-ID: <580765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580765
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2e663cfd3d027712ccdadf0b5c13434069411634

### Introduction

Building **riseup-vpn** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A riseup-vpn && nix-build '<nixpkgs>' -A riseup-vpn --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#riseup-vpn && nix build nixpkgs#riseup-vpn --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A riseup-vpn)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#riseup-vpn)
```
### Diffoscope log
```console
--- /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8
+++ /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8.check
│   --- /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8/bin
├── +++ /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8.check/bin
│ │   --- /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8/bin/.riseup-vpn-wrapped
│ ├── +++ /nix/store/65s6ai0b7hpghsb2gkk26in3j2k87rnq-riseup-vpn-0.24.8.check/bin/.riseup-vpn-wrapped
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -9640,15 +9640,15 @@
│ │ │              "tosURL": "https://riseup.net/tos",
│ │ │              "helpURL": "https://riseup.net/support",
│ │ │              "askForDonations": true,
│ │ │              "donateURL": "https://riseup.net/vpn/donate",
│ │ │              "apiURL": "https://api.black.riseup.net/",
│ │ │              "apiVersion": 3,
│ │ │              "geolocationAPI": "https://api.black.riseup.net:9001/json",
│ │ │ +            "timeStamp": "2026-10-30 01:10:53",
│ │ │ -            "timeStamp": "2026-10-22 13:16:35",
│ │ │              "caCertString": "-----BEGIN CERTIFICATE-----\nMIIFjTCCA3WgAwIBAgIBATANBgkqhkiG9w0BAQ0FADBZMRgwFgYDVQQKDA9SaXNl\ndXAgTmV0d29ya3MxGzAZBgNVBAsMEmh0dHBzOi8vcmlzZXVwLm5ldDEgMB4GA1UE\nAwwXUmlzZXVwIE5ldHdvcmtzIFJvb3QgQ0EwHhcNMTQwNDI4MDAwMDAwWhcNMjQw\nNDI4MDAwMDAwWjBZMRgwFgYDVQQKDA9SaXNldXAgTmV0d29ya3MxGzAZBgNVBAsM\nEmh0dHBzOi8vcmlzZXVwLm5ldDEgMB4GA1UEAwwXUmlzZXVwIE5ldHdvcmtzIFJv\nb3QgQ0EwggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQC76J4ciMJ8Sg0m\nTP7DF2DT9zNe0Csk4myoMFC57rfJeqsAlJCv1XMzBmXrw8wq/9z7XHv6n/0sWU7a\n7cF2hLR33ktjwODlx7vorU39/lXLndo492ZBhXQtG1INMShyv+nlmzO6GT7ESfNE\nLliFitEzwIegpMqxCIHXFuobGSCWF4N0qLHkq/SYUMoOJ96O3hmPSl1kFDRMtWXY\niw1SEKjUvpyDJpVs3NGxeLCaA7bAWhDY5s5Yb2fA1o8ICAqhowurowJpW7n5ZuLK\n5VNTlNy6nZpkjt1QycYvNycffyPOFm/Q/RKDlvnorJIrihPkyniV3YY5cGgP+Qkx\nHUOT0uLA6LHtzfiyaOqkXwc4b0ZcQD5Vbf6Prd20Ppt6ei0zazkUPwxld3hgyw58\nm/4UIjG3PInWTNf293GngK2Bnz8Qx9e/6TueMSAn/3JBLem56E0WtmbLVjvko+LF\nPM5xA+m0BmuSJtrD1MUCXMhqYTtiOvgLBlUm5zkNxALzG+cXB28k6XikXt6MRG7q\nhzIPG38zwkooM55yy5i1YfcIi5NjMH6A+t4IJxxwb67MSb6UFOwg5kFokdONZcwj\nshczHdG9gLKSBIvrKa03Nd3W2dF9hMbRu//STcQxOailDBQCnXXfAATj9pYzdY4k\nha8VCAREGAKTDAex9oXf1yRuktES4QIDAQABo2AwXjAdBgNVHQ4EFgQUC4tdmLVu\nf9hwfK4AGliaet5KkcgwDgYDVR0PAQH/BAQDAgIEMAwGA1UdEwQFMAMBAf8wHwYD\nVR0jBBgwFoAUC4tdmLVuf9hwfK4AGliaet5KkcgwDQYJKoZIhvcNAQENBQADggIB\nAGzL+GRnYu99zFoy0bXJKOGCF5XUXP/3gIXPRDqQf5g7Cu/jYMID9dB3No4Zmf7v\nqHjiSXiS8jx1j/6/Luk6PpFbT7QYm4QLs1f4BlfZOti2KE8r7KRDPIecUsUXW6P/\n3GJAVYH/+7OjA39za9AieM7+H5BELGccGrM5wfl7JeEz8in+V2ZWDzHQO4hMkiTQ\n4ZckuaL201F68YpiItBNnJ9N5nHr1MRiGyApHmLXY/wvlrOpclh95qn+lG6/2jk7\n3AmihLOKYMlPwPakJg4PYczm3icFLgTpjV5sq2md9bRyAg3oPGfAuWHmKj2Ikqch\nTd5CHKGxEEWbGUWEMP0s1A/JHWiCbDigc4Cfxhy56CWG4q0tYtnc2GMw8OAUO6Wf\nXu5pYKNkzKSEtT/MrNJt44tTZWbKV/Pi/N2Fx36my7TgTUj7g3xcE9eF4JV2H/sg\ntsK3pwE0FEqGnT4qMFbixQmc8bGyuakr23wjMvfO7eZUxBuWYR2SkcP26sozF9PF\ntGhbZHQVGZUTVPyvwahMUEhbPGVerOW0IYpxkm0x/eaWdTc4vPpf/rIlgbAjarnJ\nUN9SaWRlWKSdP4haujnzCoJbM7dU9bjvlGZNyXEekgeT0W2qFeGGp+yyUWw8tNsp\n0BuC1b7uW/bBn/xKm319wXVDvBgZgcktMolak39V7DVO\n-----END CERTIFICATE-----\n-----BEGIN CERTIFICATE-----\nMIIBYjCCAQigAwIBAgIBATAKBggqhkjOPQQDAjAXMRUwEwYDVQQDEwxMRUFQIFJv\nb3QgQ0EwHhcNMjExMTAyMTkwNTM3WhcNMjYxMTAyMTkxMDM3WjAXMRUwEwYDVQQD\nEwxMRUFQIFJvb3QgQ0EwWTATBgcqhkjOPQIBBggqhkjOPQMBBwNCAAQxOXBGu+gf\npjHzVteGTWL6XnFxtEnKMFpKaJkA/VOHmESzoLsZRQxt88GssxaqC01J17idQiqv\nzgNpedmtvFtyo0UwQzAOBgNVHQ8BAf8EBAMCAqQwEgYDVR0TAQH/BAgwBgEB/wIB\nATAdBgNVHQ4EFgQUZdoUlJrCIUNFrpffAq+LQjnwEz4wCgYIKoZIzj0EAwIDSAAw\nRQIgfr3w4tnRG+NdI3LsGPlsRktGK20xHTzsB3orB0yC6cICIQCB+/9y8nmSStfN\nVUMUyk2hNd7/kC8nL222TTD7VZUtsg==\n-----END CERTIFICATE-----"
│ │ │          }
│ │ │  import QtQuick
│ │ │  ThemeObject {
│ │ │          bgColor: "#f3f3f3"
│ │ │          fgColor: "#ffffff"
│ │ │          iconOn: "../resources/riseup_green_shield.svg"
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -72628,16 +72628,16 @@
│ │ │    0x00b3fb10 20226170 69566572 73696f6e 223a2033  "apiVersion": 3
│ │ │    0x00b3fb20 2c0a2020 20202020 20202020 20202267 ,.            "g
│ │ │    0x00b3fb30 656f6c6f 63617469 6f6e4150 49223a20 eolocationAPI":
│ │ │    0x00b3fb40 22687474 70733a2f 2f617069 2e626c61 "https://api.bla
│ │ │    0x00b3fb50 636b2e72 69736575 702e6e65 743a3930 ck.riseup.net:90
│ │ │    0x00b3fb60 30312f6a 736f6e22 2c0a2020 20202020 01/json",.
│ │ │    0x00b3fb70 20202020 20202274 696d6553 74616d70       "timeStamp
│ │ │ +  0x00b3fb80 223a2022 32303236 2d31302d 33302030 ": "2026-10-30 0
│ │ │ +  0x00b3fb90 313a3130 3a353322 2c0a2020 20202020 1:10:53",.
│ │ │ -  0x00b3fb80 223a2022 32303236 2d31302d 32322031 ": "2026-10-22 1
│ │ │ -  0x00b3fb90 333a3136 3a333522 2c0a2020 20202020 3:16:35",.
│ │ │    0x00b3fba0 20202020 20202263 61436572 74537472       "caCertStr
│ │ │    0x00b3fbb0 696e6722 3a20222d 2d2d2d2d 42454749 ing": "-----BEGI
│ │ │    0x00b3fbc0 4e204345 52544946 49434154 452d2d2d N CERTIFICATE---
│ │ │    0x00b3fbd0 2d2d5c6e 4d494946 6a544343 41335767 --\nMIIFjTCCA3Wg
│ │ │    0x00b3fbe0 41774942 41674942 4154414e 42676b71 AwIBAgIBATANBgkq
│ │ │    0x00b3fbf0 686b6947 39773042 41513046 4144425a hkiG9w0BAQ0FADBZ
│ │ │    0x00b3fc00 4d526777 46675944 5651514b 44413953 MRgwFgYDVQQKDA9S
```
### Notify maintainers

@ju1m

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580765
