From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 15:43:46 +0000
Message-ID: <460374.r3454134946@nixpkgs.nixlore.dev>
In-Reply-To: <460374@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#pullrequestreview-3454134946
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

anyway, builds successfully now:
```console
...
firecracker-static-x86_64-unknown-linux-musl> shrinking /nix/store/n5m0ml7gwvw45136q4ksnbf6brvjzq6a-firecracker-static-x86_64-unknown-linux-musl-1.13.1/bin/firecracker
firecracker-static-x86_64-unknown-linux-musl> checking for references to /build/ in /nix/store/n5m0ml7gwvw45136q4ksnbf6brvjzq6a-firecracker-static-x86_64-unknown-linux-musl-1.13.1...
firecracker-static-x86_64-unknown-linux-musl> patching script interpreter paths in /nix/store/n5m0ml7gwvw45136q4ksnbf6brvjzq6a-firecracker-static-x86_64-unknown-linux-musl-1.13.1
firecracker-static-x86_64-unknown-linux-musl> stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/n5m0ml7gwvw45136q4ksnbf6brvjzq6a-firecracker-static-x86_64-unknown-linux-musl-1.13.1/bin
/nix/store/n5m0ml7gwvw45136q4ksnbf6brvjzq6a-firecracker-static-x86_64-unknown-linux-musl-1.13.1

$ result/bin/firecracker -h
Firecracker v1.13.1

optional arguments:
  --api-sock <api-sock>                                     Path to unix domain socket used by the API. [default: "/run/firecracker.socket"]
  --boot-timer                                              Whether or not to load boot timer device for logging elapsed time since InstanceStart command.
  --config-file <config-file>                               Path to a file that contains the microVM configuration in JSON format.
  --describe-snapshot <describe-snapshot>                   Print the data format version of the provided snapshot state file.
  --enable-pci                                              Enables PCIe support.
  --help                                                    Show the help message.
  --http-api-max-payload-size <http-api-max-payload-size>   Http API request payload max size, in bytes. [default: "51200"]
  --id <id>                                                 MicroVM unique identifier. [default: "anonymous-instance"]
  --level <level>                                           Set the logger level.
...
```
and you won't wait long, Aleksana has merge permissions and is already here

Reviewed-by: acid-bong <acid-bong@users.noreply.github.com>
