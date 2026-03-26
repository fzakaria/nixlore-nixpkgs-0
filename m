From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.14 -> 3.2.15
Date: Thu, 26 Mar 2026 20:11:53 +0000
Message-ID: <503817.c4137913698@nixpkgs.nixlore.dev>
In-Reply-To: <503817@nixpkgs.nixlore.dev>
References: <503817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503817#issuecomment-4137913698
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, first of all thanks for the update! The update itself looks good to me and works well on linux. Here are some things that still need tweaking:
- The build doesn't currently work on darwin. Looking at the logs, setting `__darwinAllowLocalNetworking = true`  is probably going to fix it.
- ~~The update script currently fails on me, I'm going to look more into this.~~ *It seems to have been a bit flaky on my end with hashes that are not the correct length but it works now.*
- You can remove `nix-update-script` from the inputs now as it is no longer used :)

### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- r2modman

---

Error logs: `aarch64-darwin`

r2modman
<pre> Build mode............. electron
 Pkg quasar............. v2.19.1
 Pkg @quasar/app-vite... v2.5.4
 Pkg vite............... v8.0.2
 Debugging.............. no
 Publishing............. no

 App • Using quasar.config.ts in &quot;ts&quot; format
isFlatpakTarget false
 App •  WAIT  • Compiling of Electron UI with Vite in progress...
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: &#x27;ENOTFOUND&#x27;,
  syscall: &#x27;getaddrinfo&#x27;,
  hostname: &#x27;localhost&#x27;
}

 App • ⚠️   FAIL  App build failed (check the log above)
</pre>
