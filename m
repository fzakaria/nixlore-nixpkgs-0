From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-pam: fix platform checks for audit/logind
Date: Thu, 28 Aug 2025 07:38:29 +0000
Message-ID: <432924.c3232308040@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3232308040
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also confused why it even tries to use util-linux:
```

       … while evaluating the attribute 'libuuid'
         at /nix/store/wn11jn92h0yqjnq3hwh13d4v9x9q1cf6-source/pkgs/top-level/all-packages.nix:10464:3:
        10463|
        10464|   libuuid = if stdenv.hostPlatform.isLinux then util-linuxMinimal else null;
             |   ^
        10465|

       … while evaluating util-linuxMinimal
         at /nix/store/wn11jn92h0yqjnq3hwh13d4v9x9q1cf6-source/pkgs/top-level/all-packages.nix:10464:49:
        10463|
        10464|   libuuid = if stdenv.hostPlatform.isLinux then util-linuxMinimal else null;
             |                                                 ^
        10465|

       … while evaluating an expression to select 'override' on it
         at /nix/store/wn11jn92h0yqjnq3hwh13d4v9x9q1cf6-source/pkgs/top-level/all-packages.nix:10900:23:
        10899|
        10900|   util-linuxMinimal = util-linux.override {
             |                       ^
        10901|     fetchurl = stdenv.fetchurlBoot;
```

imo it should just null out instead of trying to eval util-linux?
