From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Mon, 06 Oct 2025 13:20:40 +0000
Message-ID: <448965.c3371619043@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#issuecomment-3371619043
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier attempt cd48d25 also failed.

```bash
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/2dad10142fae482e3b7859118467bfbf38fbb4d5.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' -A python313Packages.vllm
```
```console
[nixbuild.net] Build 4588139 finished in 38 minutes with status 'build_failed'. Max memory usage was 73.7 of 128.5 GB. Average CPU utilization was 84% of 15 CPUs.
```
[See this link for more details and logs.](https://nixbuild.net/builds/4588139?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg-IO90wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOuEmAISJAgAEiBU760m70H7kmRxnl5BIWpoKX2XOGa9jAUUfhKSOJnEJBpATTI36yqUxvu3cVID9cOSEe2gacXgz9WutIPiWYYE8ttVoGxmMPSA0Px0mvNQ-FipKTs2cMD2Qwx2cV70VY7XCyIiCiAsZ3Akcp8Wh5kKhXMcokWk_EPjVAufbR8ia1mbWpnT_Q==)
