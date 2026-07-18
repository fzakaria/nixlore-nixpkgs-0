From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] socket-vmnet: init at 1.2.2; minikube: add socket_vmnet support
Date: Sat, 18 Jul 2026 10:28:37 +0000
Message-ID: <543157.c5010919555@nixpkgs.nixlore.dev>
In-Reply-To: <543157@nixpkgs.nixlore.dev>
References: <543157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543157#issuecomment-5010919555
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin (macOS 26). Built minikube with `withQemu = true` and it also built socket_vmnet as expected. Created a socket_vmnet like in the description and started minikube with `--driver=qemu2 --network=socket_vmnet`, it picks up socket_vmnet_client from the store via `MINIKUBE_SOCKET_VMNET_CLIENT_PATH`, starts without error, and no longer shows the network warning. I set up a minikube tunnel, added a service, and exposed it, which does assign an external IP so that all works.

One thing I found is apparently if socket_vmnet is available/in PATH it defaults to that network type, so now running it without the network flag and without the socket running errors rather than running the builtin network. I think that's probably fine since like you said it's not recommended to run it that way anyway but I thought I'd still mention it. I think ideally there could be a nix-darwin module that sets up socket_vmnet as a service automatically but thats obv a whole separate issue.

Also I'm not actually a reviewer so I can't approve the changes or anything but fwiw lgtm!
