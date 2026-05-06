From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Wed, 06 May 2026 20:01:57 +0000
Message-ID: <517400.r4239106286@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#pullrequestreview-4239106286
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, the package continues to build successfully, but I can't spot jemalloc in the dep list on darwin
```console
[nix-shell:~/.cache/nixpkgs-review/pr-517400-1]$ otool -L ./results/ty-aarch64-darwin/bin/ty | sort
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices (compatibility version 1.0.0, current version 1226.0.0)
	/System/Library/Frameworks/Foundation.framework/Versions/C/Foundation (compatibility version 300.0.0, current version 2420.0.0)
	/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
	/usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
./results/ty-aarch64-darwin/bin/ty:
```

when compared against ruff:
```console
-> % otool -L ./result/bin/ruff | sort
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices (compatibility version 1.0.0, current version 1226.0.0)
	/nix/store/hjr35k1yq2f7rm3j5hmxn8gb6za4557r-jemalloc-5.3.0-unstable-2025-09-12/lib/libjemalloc.2.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
./result/bin/ruff:
```

both specify `buildInputs = [ rust-jemalloc-sys ];` what could the problem be?
