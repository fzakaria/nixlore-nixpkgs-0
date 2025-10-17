From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: fix build with cmake 4
Date: Fri, 17 Oct 2025 15:40:58 +0000
Message-ID: <452764.c3416096959@nixpkgs.nixlore.dev>
In-Reply-To: <452764@nixpkgs.nixlore.dev>
References: <452764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452764#issuecomment-3416096959
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this
```
    substituteInPlace CMakeLists.txt \
        --replace 'CMAKE_OSX_DEPLOYMENT_TARGET "10.9"' 'CMAKE_OSX_DEPLOYMENT_TARGET "10.15"'
```

to `postPatch` fixes it, it builds and runs fine on MacOS 26 Tahoe.

It is not the cleanest way though, an upstream patch would probably be a better long-term fix, but maybe good enough in the mean-time?
