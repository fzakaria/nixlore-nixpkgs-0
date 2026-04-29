From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Can't do an Element Call
Date: Wed, 29 Apr 2026 19:09:59 +0000
Message-ID: <512307.c4346762305@nixpkgs.nixlore.dev>
In-Reply-To: <512307@nixpkgs.nixlore.dev>
References: <512307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512307#issuecomment-4346762305
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve Using the docker image: `matrixdotorg/synapse:latest`

As I've said, the Web, Ubuntu and Windows the clients show the option to make an Element Call - but the NixOS client doesn't. This makes me think that the problem is not my server configuration. Unless there is some kind of client configuration I'm missing? (Even though I didn't make any client side configuration changes to make the other clients work except for the web client).

  Here is a docker inspect on the id of the image:
```json
[
    {
        "Id": "sha256:0cd4c2bbf047c4c80779564302f5db3d15647540e2d76643870cb6f7def25a43",
        "RepoTags": [
            "matrixdotorg/synapse:latest"
        ],
        "RepoDigests": [
            "matrixdotorg/synapse@sha256:9d6bef0a269608d4422bbc5a39140f4a7f667802bcdac143eac0f41f80924dcf"
        ],
        "Parent": "",
        "Comment": "buildkit.dockerfile.v0",
        "Created": "2026-04-08T14:03:08.333983542Z",
        "DockerVersion": "",
        "Author": "",
        "Architecture": "amd64",
        "Os": "linux",
        "Size": 345450744,
        "GraphDriver": {
            "Data": {
                "LowerDir": "/mnt/.ix-apps/docker/overlay2/3b71d3ac75a0126fa3db887f625df83b177e414684d90ec3b0d0398e6a2c1151/diff:/mnt/.ix-apps/docker/overlay2/65df7c363502aab7a502b3b8dc9d59ed1337ecc519f981499db494a78b10c1c5/diff:/mnt/.ix-apps/docker/overlay2/3903eae1a4828b39eaf8ac88850c842da19734dba7aa6059ede1067defffdabf/diff:/mnt/.ix-apps/docker/overlay2/05d7b142a5f02ed8e6792985915a97e2f1e4c54027a31d90ac98b9321e90aeb6/diff:/mnt/.ix-apps/docker/overlay2/39adf0079c60703a981e3aaa50232cb3bb7f0b3360c9cf596a2007e766d68992/diff:/mnt/.ix-apps/docker/overlay2/6e9855fc7f2a7ac8c39fe44b2b212e48392156ac88db967aabb7ef980800c5ec/diff:/mnt/.ix-apps/docker/overlay2/9c216a2587561dcda142269d588f53d817cf602e3c11f490db9cf0d3220e8d0d/diff:/mnt/.ix-apps/docker/overlay2/d2c57835d818da146c688ab3dfb7bcad51da7991c79191cc5f69860ae39e5090/diff:/mnt/.ix-apps/docker/overlay2/3883d4c4708714274cebbc8e970f6dc3e78afab5c489c758ad95359be69c3b57/diff",
                "MergedDir": "/mnt/.ix-apps/docker/overlay2/3fd94a22b4fc6778d3e5907bf1abdd63e4f46cee145859b4f8a9eef55a38d866/merged",
                "UpperDir": "/mnt/.ix-apps/docker/overlay2/3fd94a22b4fc6778d3e5907bf1abdd63e4f46cee145859b4f8a9eef55a38d866/diff",
                "WorkDir": "/mnt/.ix-apps/docker/overlay2/3fd94a22b4fc6778d3e5907bf1abdd63e4f46cee145859b4f8a9eef55a38d866/work"
            },
            "Name": "overlay2"
        },
        "RootFS": {
            "Type": "layers",
            "Layers": [
                "sha256:60e70dddd9ea3b1c77c62fe78be1d9f485706b6fe6052c3d88612bd8f56acd67",
                "sha256:9c8e69b0856bbc88ac669c9bf6fcad015c6cc90a87dde2498284e2cabc90edc6",
                "sha256:052f9af9836315d4e76e0d2f7cd8c59088015d73ebd165dc230bcbc769a40d36",
                "sha256:50f83c19a538965307cf9c8c4c945535c9ceadda4bb6edfa243f98a17a170e22",
                "sha256:cfe973b53e72aecc22a2a8f49d023bebb94356a491cb93c6106d9a73601311d8",
                "sha256:f7123a92239f5ed4a1dd55c8d0c1df8b8303f356ab022bb90aabe0f228527e2b",
                "sha256:43bbc0580a78d2f508601807ca3151c08740c41f03cd65a0e9670f559bae87e0",
                "sha256:ea24a129287e93e9d8d6d4ba8d862ef1c25a511d672998246014752e453cb2dc",
                "sha256:eae3748677a2f9a6f51d678d968e0bf27eb8c56795a3491a57da74ac24dd6d0f",
                "sha256:6591ec1716f80cd86498d5978349441ef701234249eabf591cfefa346f804141"
            ]
        },
        "Metadata": {
            "LastTagTime": "0001-01-01T00:00:00Z"
        },
        "Config": {
            "Cmd": null,
            "Entrypoint": [
                "/start.py"
            ],
            "Env": [
                "PATH=/usr/local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "GPG_KEY=XXX",
                "PYTHON_VERSION=3.13.12",
                "PYTHON_SHA256=2a84cd31dd8d8ea8aaff75de66fc1b4b0127dd5799aa50a64ae9a313885b4593",
                "SYNAPSE_VERSION_STRING="
            ],
            "ExposedPorts": {
                "19090/tcp": {},
                "8008/tcp": {},
                "8448/tcp": {}
            },
            "Healthcheck": {
                "Interval": 15000000000,
                "StartPeriod": 5000000000,
                "Test": [
                    "CMD-SHELL",
                    "curl -fSs http://localhost:8008/health || exit 1"
                ],
                "Timeout": 5000000000
            },
            "Labels": {
                "gitsha1": "4ea109aa5cdeb52ab63d619f676ffe490fc86557",
                "org.opencontainers.image.documentation": "https://element-hq.github.io/synapse/latest/",
                "org.opencontainers.image.licenses": "AGPL-3.0-or-later OR LicenseRef-Element-Commercial",
                "org.opencontainers.image.source": "https://github.com/element-hq/synapse.git",
                "org.opencontainers.image.url": "https://github.com/element-hq/synapse",
                "org.opencontainers.image.version": "1.151.0"
            },
            "OnBuild": null,
            "User": "",
            "Volumes": null,
            "WorkingDir": ""
        }
    }
]
```
