From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Fri, 31 Jul 2026 20:46:54 +0000
Message-ID: <524389.c5147317670@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-5147317670
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Unfortunately the current fix still fails when using a swap file together with random encryption. The `isDevice` check might be not enough.

```
Jul 31 22:56:30 nixos systemd[1]: dev-mapper-var\x2dlib\x2dswapfile.device: Job dev-mapper-var\x2dlib\x2dswapfile.device/start timed out.
Jul 31 22:56:30 nixos systemd[1]: Timed out waiting for device /dev/mapper/var-lib-swapfile.
Jul 31 22:56:30 nixos systemd[1]: Dependency failed for /dev/mapper/var-lib-swapfile.
Jul 31 22:56:30 nixos systemd[1]: Dependency failed for Swaps.
Jul 31 22:56:30 nixos systemd[1]: swap.target: Job swap.target/start failed with result 'dependency'.
Jul 31 22:56:30 nixos systemd[1]: dev-mapper-var\x2dlib\x2dswapfile.swap: Job dev-mapper-var\x2dlib\x2dswapfile.swap/start failed with result 'dependency'.
Jul 31 22:56:30 nixos systemd[1]: dev-mapper-var\x2dlib\x2dswapfile.device: Job dev-mapper-var\x2dlib\x2dswapfile.device/start failed with result 'timeout'.
```
