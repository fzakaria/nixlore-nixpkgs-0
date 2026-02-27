From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 07:08:46 +0000
Message-ID: <494583.c3971225638@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971225638
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the idea of being able to do something akin to `ceph.overrideAttrs ({ patches ? [], ... }: { patches = patches ++ []; })` requires some changes anyway. Currently using the overrides will always only override the C++ code while the Python code will use the original src. However with the current code structure it is possible to run `ceph.overrideAttrs ({ src, ... }: { src = src.overrideAttrs ({ patches ? [], ... }: { patches = patches ++ []; }); })`. Someone please leave some ideas in regards to handling that ^^"
