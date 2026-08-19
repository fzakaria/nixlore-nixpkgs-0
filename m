From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify: modernize and refactor
Date: Wed, 19 Aug 2026 12:48:19 +0000
Message-ID: <553987.c5342317634@nixpkgs.nixlore.dev>
In-Reply-To: <553987@nixpkgs.nixlore.dev>
References: <553987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553987#issuecomment-5342317634
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried replacing the embedded CEF with the cef-binary package, it won't work but let's document it here:

To replace the bundeled CEF you would add the following in the installPhase:
```bash
cp -r ${cef}/Release/. "$out/share/spotify/"
cp -r ${cef}/Resources/. "$out/share/spotify/"
```
You also need to match the CEF Version like this:
```nix
cef = cef-binary.override {
    version = "146.0.10";
    gitRevision = "8219561";
    chromiumVersion = "146.0.7680.179";
    srcHashes = {
      x86_64-linux = "sha256-xJ4txYZkjfQZSEbn31sbDMKkvZfPMGPDD6sNFUvLzBw=";
    };
  };
```
It can be found in the embedded version with the following command:
```bash
strings ./result/share/spotify/libcef.so | grep -Eo '[0-9]+(\.[0-9]+)+\+g[0-9a-f]+(\+chromium-[0-9]+(\.[0-9]+)+)?'
```

Because otherwise the following error ocurrs:
```
[0818/112005.171742:FATAL:external/cef_linux64_minimal/libcef_dll/wrapper/libcef_dll_wrapper.cc:65] Check failed: !strcmp(api_hash, CEF_API_HASH_PLATFORM). API hashes for libcef and libcef_dll_wrapper do not match.
[1]    224280 trace trap (core dumped)  ./result/bin/spotify
```

Unfortunately after all of that it will still not work as it fails to load the V8 context snapshot:
https://gist.github.com/rxri/e561fff9a7a681565312c71829cb5184

Apparently V8 will disregard any context not generated for right chromium version, even though we match the version it is still not working

To verify if the V8 fails, enable remote debugging and attach to it:
```
./result/bin/spotify --remote-debugging-port=8088 --remote-allow-origins=http://127.0.0.1:8088
```
