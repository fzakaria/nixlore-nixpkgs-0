From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.triton: 3.7.1 -> 3.8.0; python3Packages.torch: 2.13.0 -> 2.14.1
Date: Tue, 13 Oct 2026 15:33:49 +0000
Message-ID: <559522.c6149182616@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522#issuecomment-6149182616
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CMAKE_INSTALL_PREFIX` changes from `/build/pytorch/torch` on 2.13 to `/build/tmpfsyw2uas/wheel/platlib/torch` on 2.14. At least on the rocm build.  Manually setting it allows rocm to build rather than error.

To figure out if this is a rocm specific issue: if you have a cuda build please check what the cmake summary prints for that value. 

Adjacent discussion here? https://github.com/pytorch/pytorch/pull/191494
