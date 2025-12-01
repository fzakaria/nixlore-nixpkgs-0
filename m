From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libkate
Date: Mon, 01 Dec 2025 19:58:25 +0000
Message-ID: <466928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466928
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce: `nix build github:nixos/nixpkgs/662d28f597f1096b71d314c56a5d6984c41546a8#legacyPackages.x86_64-linux.libkate --option substitute false`

Hydra cannot reproduce the build failure as it has cached the source. The source for `libkate` is unavailable when building without substituters:

```
trying https://gitlab.xiph.org//api/v4/projects/xiph%2Fkate/repository/archive.tar.gz?sha=refs%2Ftags%2Fkate-0.4.3
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   120 100   120   0     0   224     0  --:--:-- --:--:-- --:--:--   223
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
100   120 100   120   0     0   685     0  --:--:-- --:--:-- --:--:--   689
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
100   120 100   120   0     0   682     0  --:--:-- --:--:-- --:--:--   681
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
100   120 100   120   0     0   676     0  --:--:-- --:--:-- --:--:--   677
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466928
