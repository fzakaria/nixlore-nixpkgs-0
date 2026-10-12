From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: disable LTO on aarch64
Date: Mon, 12 Oct 2026 22:08:27 +0000
Message-ID: <573300.c6133509330@nixpkgs.nixlore.dev>
In-Reply-To: <573300@nixpkgs.nixlore.dev>
References: <573300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573300#issuecomment-6133509330
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc fix was already applied in 21e5cb56d0421d81bba950c6f5edde447c7f2410. 

I also tried a few other things before this:

1. unconditional `asimd-only`
2. `ENABLE_SVE=OFF`: still crashed, SVE still present at shifted offsets

LTE off resolves it per upstream refs https://github.com/openvinotoolkit/openvino/pull/35994, https://github.com/openvinotoolkit/openvino/pull/36453
