From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Mon, 12 Jan 2026 16:24:36 +0000
Message-ID: <479140.c3739405671@nixpkgs.nixlore.dev>
In-Reply-To: <479140@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#issuecomment-3739405671
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not build it from source? It is just go or is there something complicated?

In my first implementation of this PR, i built from source, but i need to add the following code to built successfully.

```nix
tags = [ "noembedbins" ];
```

See [this commit](https://github.com/NixOS/nixpkgs/commit/d2c7d02c4e959f6393369cef69908ca8fcf389b0)

The project use custom Makefile with Docker environments to build binary with embedded bins from Kubernetes.

When i built from source, the basic command seems to works, but i don't know if it's not break something. To avoid any problem, i preferred to just deploy from binary for now to avoid possible breakage.
