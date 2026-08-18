From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.7.1 -> 0.13.0
Date: Tue, 18 Aug 2026 02:55:01 +0000
Message-ID: <490008.c5322927211@nixpkgs.nixlore.dev>
In-Reply-To: <490008@nixpkgs.nixlore.dev>
References: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008#issuecomment-5322927211
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refreshed the PR. I used a clanker and reviewed the changes myself. Notably clanker improved the release notes and existing tests and fixed reported building issues:
````
The two reported failures were handled differently:

1. **`aws-lc-sys` requires CMake**

   The final package adds `cmake` as an argument and native build dependency:

   ```nix
   {
     cmake,
     # ...
   }:

   nativeBuildInputs = [
     cmake
     protobuf
     pkg-config
     rustPlatform.bindgenHook
   ];
   ```

   We explicitly tested 0.10.1 without it and reproduced `Missing dependency: cmake`, so it remains necessary.

2. **RocksDB 8.10 lacked the required `<cstdint>` include**

   The proposed fix for 0.10.0 was:

   ```nix
   CXXFLAGS = "-include cstdint";
   ```

   However, the refreshed PR updates Fedimint to 0.10.1, which moved from vendored RocksDB 8.10 to
 10.4.2. The affected old source is therefore no longer compiled, so the workaround was removed rather than carrying a stale global compiler flag.

The resulting 0.10.1 package completed a full native build, and the full `nixosTests.fedimintd` VM test also passed.
````

I am actually going to follow-up with an update to 0.11 after this one, but wanted to keep the scope minimal.
