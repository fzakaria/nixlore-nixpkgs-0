From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixing-station: 3.1.3 -> 3.2.0
Date: Thu, 22 Oct 2026 13:09:08 +0000
Message-ID: <568443.c6341554323@nixpkgs.nixlore.dev>
In-Reply-To: <568443@nixpkgs.nixlore.dev>
References: <568443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568443#issuecomment-6341554323
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Korny666 can you run `nix-build --check -A mixing-station.src` to ensure that you reproducibly get the hash specified in the PR?

my build log:
```shell
$ nix-build -A mixing-station.src
this derivation will be built:
  /nix/store/3v5nm2dkb5bbkqmzds0mgc9p9va8l32k-mixing-station-3.2.0.zip.drv
building '/nix/store/3v5nm2dkb5bbkqmzds0mgc9p9va8l32k-mixing-station-3.2.0.zip.drv'...
structuredAttrs is enabled

trying https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/3.2.0
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0           00:01              0
  4 67.90M   4  3.18M   0      0  1.02M      0   01:06   00:03   01:03  1.30M
  8 67.90M   8  5.63M   0      0  1.33M      0   00:51   00:04   00:47  1.58M
 11 67.90M  11  7.65M   0      0  1.46M      0   00:46   00:05   00:41  1.67M
 14 67.90M  14  9.67M   0      0  1.54M      0   00:43   00:06   00:37  1.73M
 18 67.90M  18 12.23M   0      0  1.59M      0   00:42   00:07   00:35  2.11M
 21 67.90M  21 14.70M   0      0  1.69M      0   00:40   00:08   00:32  2.06M
 26 67.90M  26 17.82M   0      0  1.83M      0   00:36   00:09   00:27  2.23M
 30 67.90M  30 20.62M   0      0  1.92M      0   00:35   00:10   00:25  2.37M
 33 67.90M  33 23.01M   0      0  1.96M      0   00:34   00:11   00:23  2.44M
 37 67.90M  37 25.57M   0      0  2.01M      0   00:33   00:12   00:21  2.64M
 42 67.90M  42 29.06M   0      0  2.12M      0   00:32   00:13   00:19  2.86M
 48 67.90M  48 33.23M   0      0  2.25M      0   00:30   00:14   00:16  3.07M
 55 67.90M  55 37.81M   0      0  2.40M      0   00:28   00:15   00:13  3.42M
 58 67.90M  58 39.88M   0      0  2.31M      0   00:29   00:17   00:12  3.03M
 67 67.90M  67 45.84M   0      0  2.50M      0   00:27   00:18   00:09  3.64M
 73 67.90M  73 49.85M   0      0  2.52M      0   00:26   00:19   00:07  3.44M
 73 67.90M  73 49.85M   0      0  2.40M      0   00:28   00:20   00:08  2.75M
 73 67.90M  73 49.85M   0      0  2.29M      0   00:29   00:21   00:08  1.99M
 73 67.90M  73 49.85M   0      0  2.19M      0   00:30   00:22   00:08  1.81M
 73 67.90M  73 49.85M   0      0  2.09M      0   00:32   00:23   00:09 750.7k
 73 67.90M  73 49.85M   0      0  2.01M      0   00:33   00:24   00:09      0
 76 67.90M  76 51.78M   0      0  2.00M      0   00:33   00:25   00:08 389.1k
 84 67.90M  84 57.26M   0      0  2.12M      0   00:31   00:26   00:05  1.41M
 89 67.90M  89 60.93M   0      0  2.17M      0   00:31   00:28   00:03  2.08M
 94 67.90M  94 64.06M   0      0  2.18M      0   00:31   00:29   00:02  2.52M
 97 67.90M  97 66.44M   0      0  2.18M      0   00:31   00:30   00:01  2.95M
100 67.90M 100 67.90M   0      0  2.21M      0   00:30   00:30          2.95M
100 67.90M 100 67.90M   0      0  2.21M      0   00:30   00:30          2.95M
100 67.90M 100 67.90M   0      0  2.21M      0   00:30   00:30          2.95M
unpacking source archive /build/download.zip
error: hash mismatch in fixed-output derivation '/nix/store/3v5nm2dkb5bbkqmzds0mgc9p9va8l32k-mixing-station-3.2.0.zip.drv':
           likely URL: (unknown)
            specified: sha256-RJoAesvJeU2YZxfTUypW6TaOO9qEYYZLBNgx3gU77us=
                  got: sha256-gm71xN9UnyGmkR7/fCMEh+vf4IMDqduyBysihVpQfu8=
        expected path: /nix/store/dj6af139aaxl0a6pha03kq6k83mhccz9-mixing-station-3.2.0.zip
             got path: /nix/store/rvgz369zb70blv77x5d7ylz8vylapwza-mixing-station-3.2.0.zip
```
