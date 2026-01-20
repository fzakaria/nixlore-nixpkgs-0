From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 05:22:03 +0000
Message-ID: <479581.c3771093094@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3771093094
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the shell starts, but it errors again. For what it's worth, I'm trying to deliberately run emulated x86_64 linux environment on MacOS.

With your `lima-full`:

```
> limactl start -y --arch x86_64 --name openwrt-build-lima template://debian
WARN[0000] Template locator "template://debian" should be written "template:debian" since Lima v2.0 
INFO[0000] Terminal is not available, proceeding without opening an editor 
FATA[0000] failed to resolve vm for "/Users/kon/.lima/openwrt-build-lima/lima.yaml": unsupported arch: "x86_64" 
kon@kage:~/repos/mon.lan/build/ > limactl --version
limactl version 2.0.3
```

With my own wrapper flake:
```
> limactl start -y --arch x86_64 --name openwrt-build-lima template://debian
INFO[0000] Terminal is not available, proceeding without opening an editor 
INFO[0000] Starting the instance "openwrt-build-lima" with VM driver "qemu" 
INFO[0000] Attempting to download the image              arch=x86_64 digest="sha512:97000cb3d98ec7c5d40ba8764271cc903a1697f821ea7c7c52b6474151da425d31052fa7026396de84b6ef2671b1a6a8f2c12960c70c9afe34adf642d259b683" location="https://cloud.debian.org/images/cloud/bookworm/20251006-2257/debian-12-genericcloud-amd64-20251006-2257.qcow2"
...
> limactl --version
limactl version 1.2.2
```

I'm not sure if the difference is because of a version mismatch or what.
