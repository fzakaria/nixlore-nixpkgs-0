From: "becmer" <becmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman fails to connect container to macvlan network after netavark transition
Date: Sat, 18 Nov 2023 15:44:29 +0000
Message-ID: <250263.c1817541608@nixpkgs.nixlore.dev>
In-Reply-To: <250263@nixpkgs.nixlore.dev>
References: <250263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250263#issuecomment-1817541608
X-GitHub-Login: becmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it has been deprecated, according to its repo: https://github.com/containers/netavark-dhcp-proxy-deprecated

I tried to follow [Basic Networking](https://github.com/containers/podman/blob/main/docs/tutorials/basic_networking.md), so had to omit that step about enabling the socket. I've got an error on the next one:
```shell
$ podman run -dt --name webserver --network homenet quay.io/libpod/banner
Trying to pull quay.io/libpod/banner:latest...
Getting image source signatures
Copying blob ef4966331ce5 done   |
Copying blob 92ec11331c38 done   |
Copying blob 64dc81575282 done   |
Copying blob 2408cc74d12b done   |
Copying config 5ba9aec95f done   |
Writing manifest to image destination
Error: netavark: IO error: dhcp ipam driver is not yet supported
```
