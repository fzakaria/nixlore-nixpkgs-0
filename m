From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: 0.1.0 -> 0.3.0 and typeshed fix
Date: Wed, 03 Dec 2025 08:38:41 +0000
Message-ID: <464530.c3605679226@nixpkgs.nixlore.dev>
In-Reply-To: <464530@nixpkgs.nixlore.dev>
References: <464530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464530#issuecomment-3605679226
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday `v0.3.0` of zuban has been published which changes how vendored stubs are handled. I got it working as follows:

```nix
version = "0.3.0";
src.hash = "sha256-LHIrIO9ew5iXgem9W7QkPGic8XH6fQymLrbvQbmkB0M=";
cargoHash = "sha256-y3lqa+WWY8+KG59DzGdpiBLMybeqeN1fMAUMFidHX3Q=";

postInstall = ''
  mkdir -p $out/${python3.sitePackages}/zuban
  cp -r third_party $out/${python3.sitePackages}/zuban/
'';
```

Would you mind updating your PR so that we jump to the latest version directly?
