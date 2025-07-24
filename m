From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.13
Date: Thu, 24 Jul 2025 17:32:55 +0000
Message-ID: <427873.r3052589680@nixpkgs.nixlore.dev>
In-Reply-To: <427873@nixpkgs.nixlore.dev>
References: <427873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427873#pullrequestreview-3052589680
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Let's downgrade instead of upgrading to [v1.39.14-beta.9](https://github.com/OmniSharp/omnisharp-roslyn/releases/tag/v1.39.14-beta.9) due to it being beta

This package is broken on master (without cache):
```
nix build nixpkgs/master#omnisharp-roslyn.src --rebuild
error: builder for '/nix/store/fvd11217bqkyrcjzl8cg0l1c70dzwi8x-source.drv' failed with exit code 1;
       last 21 log lines:
       >
       > trying https://github.com/OmniSharp/omnisharp-roslyn/archive/refs/tags/v1.39.14.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
