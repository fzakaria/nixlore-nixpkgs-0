From: "ashen-dawn" <ashen-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix empty plugins dir prefix
Date: Thu, 03 Dec 2026 19:54:14 +0000
Message-ID: <590344.c7390413924@nixpkgs.nixlore.dev>
In-Reply-To: <590344@nixpkgs.nixlore.dev>
References: <590344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590344#issuecomment-7390413924
X-GitHub-Login: ashen-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is now an issue in latest NixOS 26.11 (`aarch64-linux`) with only the following overrides:

```nix
docker.override {
  buildxSupport = false;
  composeSupport = false;
};
```

Also I can add that testing an identical patch to the one in the PR (just from testing before I found the PR) seems to fix the issue on `aarch64-linux` as well (since it's marked as previously only having been built on darwin)
