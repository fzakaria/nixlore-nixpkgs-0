From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/yggdrasil: use PrivateKeyPath options
Date: Wed, 17 Sep 2025 16:10:29 +0000
Message-ID: <443791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Yggdrasil currently uses a slightly brittle key generation mechanism that asks yggdrasil to generate a config file, then extracts key material from that config file, and persists parts of the config at keysPath.

However, yggdrasil has PrivateKey / PrivateKeyPath options: https://github.com/yggdrasil-network/yggdrasil-go/issues/1280#issuecomment-3290849592

```
❯ yggdrasil -genconf -json > aaaa.json
❯ yggdrasil -useconffile aaaa.json -exportkey > aaaa.key
❯ cat aaaa.json
{
  "PrivateKey": "70dc2a2f0d264fbc1678cf120bec585900ec41af7b0b16adc401afeec2bdf6938a1c41e7adf7dbd724c16c371992899f0536f2d77f6f55bb1637980609cf8db8",
  "Peers": [],
  "InterfacePeers": {},
  "Listen": [],
  "MulticastInterfaces": [
    {
      "Regex": ".*",
      "Beacon": true,
      "Listen": true,
      "Password": ""
    }
  ],
  "AllowedPublicKeys": [],
  "IfName": "auto",
  "IfMTU": 65535,
  "NodeInfoPrivacy": false,
  "NodeInfo": null
}
❯ cat aaaa.key
-----BEGIN PRIVATE KEY-----
MC4CAQAwBQYDK2VwBCIEIHDcKi8NJk+8FnjPEgvsWFkA7EGvewsWrcQBr+7CvfaT
-----END PRIVATE KEY-----
❯ openssl pkey -in aaaa.key -pubout
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAihxB563329ckwWw3GZKJnwU28td/b1W7FjeYBgnPjbg=
-----END PUBLIC KEY-----
```

Maybe we can use this to avoid doing all this custom config assembling, and even convert old state in-place?

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11pre-git`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/443791
