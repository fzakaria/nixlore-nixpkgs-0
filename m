From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guile-gcrypt
Date: Tue, 02 Dec 2025 06:23:49 +0000
Message-ID: <467035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467035
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce: `nix build github:nixos/nixpkgs/662d28f597f1096b71d314c56a5d6984c41546a8#legacyPackages.x86_64-linux.guile-gcrypt --option substitute false`

Hydra cannot reproduce the build failure as it has cached the source. The source for `guile-gcrypt` is unavailable when building without substituters:

```
trying https://notabug.org/cwebber/guile-gcrypt/archive/v0.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:--  0:01:03 --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem : HTTP error. Will retry in 1 second. 3 retries left.
  0     0   0     0   0     0     0     0  --:--:--  0:01:00 --:--:--     0
curl: (22) The requested URL returned error: 504
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
  0     0   0     0   0     0     0     0  --:--:--  0:01:00 --:--:--     0
curl: (22) The requested URL returned error: 504
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retry left.
  0     0   0     0   0     0     0     0  --:--:--  0:01:00 --:--:--     0
curl: (22) The requested URL returned error: 504
error: cannot download source from any mirror
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467035
