From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: fix linux-sandbox
Date: Tue, 18 Nov 2025 19:56:47 +0000
Message-ID: <461754.c3549344353@nixpkgs.nixlore.dev>
In-Reply-To: <461754@nixpkgs.nixlore.dev>
References: <461754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461754#issuecomment-3549344353
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/true` part looks good to me, coreutils bin/true will be nix-provided bazel dependency and should only affect local sandbox detection (so shouldn't affect remote builds, remote builders implement their own sandboxes)

Have a draft to add the test for linux-sandbox at https://github.com/NixOS/nixpkgs/pull/462983/files feel free to reuse (or can also be merged after the fix gets in)

But for other changes I think it makes sense to do them separately, ideally with more repro details, upstream issues or discussions links etc
