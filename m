From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Mon, 20 Oct 2025 07:57:31 +0000
Message-ID: <450240.c3420969078@nixpkgs.nixlore.dev>
In-Reply-To: <450240@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#issuecomment-3420969078
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin `nixpkgs-review` finished with 
```
--------- Report for 'aarch64-darwin' ---------
1 package marked as broken and skipped:
julia
```
though I can't see where it's marked broken.

For binary package it fails on testing due to Distributed module (probably tries accessing localhost), this module was used in tests prior 1.12, currently I can't see better solution than setting JULIA_TEST_USE_MULTIPLE_WORKERS to false on darwin.

upd: setting JULIA_TEST_USE_MULTIPLE_WORKERS to false didn't help
