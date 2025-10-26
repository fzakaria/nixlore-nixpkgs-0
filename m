From: "dlovell" <dlovell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage`: unexpected behavior of `Env` values for multi-layer images
Date: Sun, 26 Oct 2025 14:00:37 +0000
Message-ID: <455641.c3448569692@nixpkgs.nixlore.dev>
In-Reply-To: <455641@nixpkgs.nixlore.dev>
References: <455641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455641#issuecomment-3448569692
X-GitHub-Login: dlovell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm that docker does ***NOT*** exhibit the above "unexpected" behavior
```
$ head Dockerfile{1,2}
==> Dockerfile1 <==
FROM nixpkgs/nix
ENV HOSTNAME=overridden
ENV MY_VAR=first-write

==> Dockerfile2 <==
FROM mytag1
ENV MY_VAR=overridden
$ docker build --tag mytag1 --file Dockerfile1 .
[+] Building 0.3s (5/5) FINISHED                                                                                                                                      docker:default
 => [internal] load build definition from Dockerfile1                                                                                                                           0.0s
 => => transferring dockerfile: 102B                                                                                                                                            0.0s
 => [internal] load metadata for docker.io/nixpkgs/nix:latest                                                                                                                   0.2s
 => [internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                 0.0s
 => CACHED [1/1] FROM docker.io/nixpkgs/nix:latest@sha256:79397901292ed23c3502177552e4d261c2d711720185e2b3a5beb715f35f595b                                                      0.0s
 => exporting to image                                                                                                                                                          0.0s
 => => exporting layers                                                                                                                                                         0.0s
 => => writing image sha256:d043bb5d6926e60d1662edc42098c5964cf68bb2501b2246c77e0f451b864181                                                                                    0.0s
 => => naming to docker.io/library/mytag1                                                                                                                                       0.0s
$ docker build --tag mytag2 --file Dockerfile2 .
[+] Building 0.1s (5/5) FINISHED                                                                                                                                      docker:default
 => [internal] load build definition from Dockerfile2                                                                                                                           0.0s
 => => transferring dockerfile: 71B                                                                                                                                             0.0s
 => [internal] load metadata for docker.io/library/mytag:latest                                                                                                                 0.0s
 => [internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                 0.0s
 => CACHED [1/1] FROM docker.io/library/mytag:latest                                                                                                                            0.0s
 => exporting to image                                                                                                                                                          0.0s
 => => exporting layers                                                                                                                                                         0.0s
 => => writing image sha256:9bfd1c7656095ff5d2fd0cb935d7728ce10dd749a1fbb43abd4856687dfbc325                                                                                    0.0s
 => => naming to docker.io/library/mytag2                                                                                                                                       0.0s
$ docker run --env MY_NEW_VAR=first-write --interactive --tty mytag2 env | grep 'HOSTNAME\|MY'
HOSTNAME=overridden
MY_NEW_VAR=first-write
MY_VAR=overridden
```
