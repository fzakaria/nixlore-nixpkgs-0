From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sun, 25 Jan 2026 11:47:29 +0000
Message-ID: <479102.c3796496798@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3796496798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I'm sorry, I confused `doCheck` and `doInstallCheck`. First of all, set:

```nix
# Fails due to sandbox not providing /etc/protocols file
doInstallCheck = !stdenv.hostPlatform.isDarwin;
```

As for `doCheck`, generally speaking `buildGoModule` doesn't run Go tests by default, but enabling them is encouraged. If you are sure that a substantial amount of them requires network connection then it is a good idea to explicitly set `doCheck = false;` and explaining that in Nix comment. You sort of did that, but the `excludedPackages` is confusing - if you are disabling the tests totally due to internet requirement, and the `excludedPackages` simply cause additional issues with the tests, but not the actual build, then there's no use in excluding these packages. I hope I explained well.
